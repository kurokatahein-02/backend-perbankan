<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use App\Models\User;
use Illuminate\Support\Facades\Hash;

class UserSeeder extends Seeder
{
    public function run(): void
    {
        User::create([
            'name' => 'Budi Santoso',
            'username' => 'budisantoso',
            'fullname' => 'Budi Santoso',
            'phone' => '081234567890',
            'dob' => '1990-01-01',
            'nik' => '1234567890123456',
            'pin' => Hash::make('123456'),
            'balance' => 50000000,
            'email' => 'budi@example.com',
            'email_verified_at' => now(),
            'password' => Hash::make('password123'),
        ]);
    }
}
