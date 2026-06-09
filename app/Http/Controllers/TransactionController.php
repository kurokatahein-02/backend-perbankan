<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Transaction;
use Illuminate\Support\Facades\DB;

class TransactionController extends Controller
{
    public function getHistory(Request $request)
    {
        $transactions = $request->user()->transactions()->orderBy('created_at', 'desc')->get();
        return response()->json([
            'transactions' => $transactions
        ]);
    }

    public function topUp(Request $request)
    {
        $request->validate([
            'target_phone' => 'required',
            'amount' => 'required|numeric|min:20000',
            'wallet_type' => 'required'
        ]);

        $user = $request->user();

        if ($user->balance < $request->amount) {
            return response()->json(['message' => 'Insufficient balance'], 400);
        }

        if ($user->is_frozen) {
            return response()->json(['message' => 'Kartu sedang dibekukan'], 400);
        }

        if ($request->amount > $user->transaction_limit) {
            return response()->json(['message' => 'Melebihi batas transaksi kartu'], 400);
        }

        DB::beginTransaction();
        try {
            $user->balance -= $request->amount;
            $user->save();

            $transaction = Transaction::create([
                'user_id' => $user->id,
                'type' => 'out',
                'category' => 'topup',
                'title' => 'Top Up ' . $request->wallet_type . ' ' . $request->target_phone,
                'amount' => $request->amount,
                'status' => 'success',
                'reference_number' => 'NEO' . time()
            ]);

            DB::commit();

            return response()->json([
                'message' => 'Top up successful',
                'transaction' => $transaction,
                'new_balance' => $user->balance
            ]);
        } catch (\Exception $e) {
            DB::rollBack();
            return response()->json(['message' => 'Top up failed', 'error' => $e->getMessage()], 500);
        }
    }

    public function pay(Request $request)
    {
        $request->validate([
            'service' => 'required',
            'customer_id' => 'required',
            'amount' => 'required|numeric|min:1'
        ]);

        $user = $request->user();

        if ($user->balance < $request->amount) {
            return response()->json(['message' => 'Insufficient balance'], 400);
        }

        if ($user->is_frozen) {
            return response()->json(['message' => 'Kartu sedang dibekukan'], 400);
        }

        if ($request->amount > $user->transaction_limit) {
            return response()->json(['message' => 'Melebihi batas transaksi kartu'], 400);
        }

        DB::beginTransaction();
        try {
            $user->balance -= $request->amount;
            $user->save();

            $transaction = Transaction::create([
                'user_id' => $user->id,
                'type' => 'out',
                'category' => 'pembayaran',
                'title' => 'Pembayaran ' . ucfirst($request->service) . ' - ' . $request->customer_id,
                'amount' => $request->amount,
                'status' => 'success',
                'reference_number' => 'NEO' . time()
            ]);

            DB::commit();

            return response()->json([
                'message' => 'Payment successful',
                'transaction' => $transaction,
                'new_balance' => $user->balance
            ]);
        } catch (\Exception $e) {
            DB::rollBack();
            return response()->json(['message' => 'Payment failed', 'error' => $e->getMessage()], 500);
        }
    }

    public function qrisPay(Request $request)
    {
        $request->validate([
            'merchant_name' => 'required',
            'amount' => 'required|numeric|min:1000'
        ]);

        $user = $request->user();

        if ($user->balance < $request->amount) {
            return response()->json(['message' => 'Insufficient balance'], 400);
        }

        if ($user->is_frozen) {
            return response()->json(['message' => 'Kartu sedang dibekukan'], 400);
        }

        if ($request->amount > $user->transaction_limit) {
            return response()->json(['message' => 'Melebihi batas transaksi kartu'], 400);
        }

        DB::beginTransaction();
        try {
            $user->balance -= $request->amount;
            $user->save();

            $title = 'QRIS ' . $request->merchant_name;
            if ($request->has('item_name') && !empty($request->item_name)) {
                $title .= ' - ' . $request->item_name;
            }

            $transaction = Transaction::create([
                'user_id' => $user->id,
                'type' => 'out',
                'category' => 'pembayaran',
                'title' => $title,
                'amount' => $request->amount,
                'status' => 'success',
                'reference_number' => 'NEO' . time()
            ]);

            DB::commit();

            return response()->json([
                'message' => 'QRIS Payment successful',
                'transaction' => $transaction,
                'new_balance' => $user->balance
            ]);
        } catch (\Exception $e) {
            DB::rollBack();
            return response()->json(['message' => 'QRIS Payment failed', 'error' => $e->getMessage()], 500);
        }
    }

    public function transfer(Request $request)
    {
        $request->validate([
            'nomor_kartu' => 'required',
            'amount' => 'required|numeric|min:1000'
        ]);

        $sender = $request->user();

        if ($sender->nomor_kartu === $request->nomor_kartu) {
            return response()->json(['message' => 'Cannot transfer to yourself'], 400);
        }

        $recipient = \App\Models\User::where('nomor_kartu', $request->nomor_kartu)->first();

        if (!$recipient) {
            return response()->json(['message' => 'Recipient not found'], 404);
        }

        if ($sender->balance < $request->amount) {
            return response()->json(['message' => 'Insufficient balance'], 400);
        }

        if ($sender->is_frozen) {
            return response()->json(['message' => 'Kartu sedang dibekukan'], 400);
        }

        if ($request->amount > $sender->transaction_limit) {
            return response()->json(['message' => 'Melebihi batas transaksi kartu'], 400);
        }

        DB::beginTransaction();
        try {
            // Deduct from sender
            $sender->balance -= $request->amount;
            $sender->save();

            // Add to recipient
            $recipient->balance += $request->amount;
            $recipient->save();

            // Record transaction for sender
            $senderTransaction = Transaction::create([
                'user_id' => $sender->id,
                'type' => 'out',
                'category' => 'transfer',
                'title' => 'Transfer ke ' . $recipient->fullname,
                'amount' => $request->amount,
                'status' => 'success',
                'reference_number' => 'TRF' . time() . rand(100, 999)
            ]);

            // Record transaction for recipient
            Transaction::create([
                'user_id' => $recipient->id,
                'type' => 'in',
                'category' => 'transfer',
                'title' => 'Terima dari ' . $sender->fullname,
                'amount' => $request->amount,
                'status' => 'success',
                'reference_number' => $senderTransaction->reference_number
            ]);

            DB::commit();

            return response()->json([
                'message' => 'Transfer successful',
                'transaction' => $senderTransaction,
                'new_balance' => $sender->balance
            ]);
        } catch (\Exception $e) {
            DB::rollBack();
            return response()->json(['message' => 'Transfer failed', 'error' => $e->getMessage()], 500);
        }
    }
}


