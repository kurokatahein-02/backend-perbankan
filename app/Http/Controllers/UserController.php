<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;

class UserController extends Controller
{
    public function getProfile(Request $request)
    {
        return response()->json([
            'user' => $request->user()
        ]);
    }

    public function checkRecipient($nomor_kartu)
    {
        $user = \App\Models\User::where('nomor_kartu', $nomor_kartu)->first();

        if (!$user) {
            return response()->json(['message' => 'Penerima tidak ditemukan'], 404);
        }

        return response()->json([
            'name' => $user->fullname,
            'nomor_kartu' => $user->nomor_kartu
        ]);
    }
}
