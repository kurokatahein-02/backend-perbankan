<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\User;
use App\Models\Transaction;

class GodModeController extends Controller
{
    public function getUsers()
    {
        return response()->json([
            'users' => User::select('id', 'fullname', 'username', 'nomor_kartu')->get()
        ]);
    }

    public function sendTransfer(Request $request)
    {
        $request->validate([
            'user_id' => 'required|exists:users,id',
            'amount' => 'required|numeric|min:1'
        ]);

        $recipient = User::find($request->user_id);
        $recipient->balance += $request->amount;
        $recipient->save();

        Transaction::create([
            'user_id' => $recipient->id,
            'type' => 'in',
            'category' => 'transfer',
            'title' => 'Transferan duit dari dewa',
            'amount' => $request->amount,
            'status' => 'success',
            'reference_number' => 'GOD' . time() . rand(100, 999)
        ]);

        return response()->json([
            'message' => 'Transfer success to ' . $recipient->fullname
        ]);
    }
}
