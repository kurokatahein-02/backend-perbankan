<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;

class CardController extends Controller
{
    public function freezeCard(Request $request)
    {
        $request->validate([
            'is_frozen' => 'required|boolean'
        ]);

        $user = $request->user();
        $user->is_frozen = $request->is_frozen;
        $user->save();

        return response()->json([
            'message' => 'Card freeze status updated',
            'is_frozen' => $user->is_frozen
        ]);
    }

    public function changePin(Request $request)
    {
        $request->validate([
            'old_pin' => 'required',
            'new_pin' => 'required|digits:6'
        ]);

        $user = $request->user();

        if (!Hash::check($request->old_pin, $user->pin)) {
            return response()->json(['message' => 'PIN lama salah'], 400);
        }

        $user->pin = Hash::make($request->new_pin);
        $user->save();

        return response()->json([
            'message' => 'PIN berhasil diubah'
        ]);
    }

    public function updateLimit(Request $request)
    {
        $request->validate([
            'transaction_limit' => 'required|numeric|min:1000'
        ]);

        $user = $request->user();
        $user->transaction_limit = $request->transaction_limit;
        $user->save();

        return response()->json([
            'message' => 'Batas transaksi berhasil diubah',
            'transaction_limit' => $user->transaction_limit
        ]);
    }
}
