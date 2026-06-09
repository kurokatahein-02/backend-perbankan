<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use App\Models\Transaction;

class TransactionSeeder extends Seeder
{
    public function run(): void
    {
        $transactions = [
            ['user_id' => 1, 'type' => 'out', 'category' => 'transfer', 'title' => 'Transfer ke Andi', 'amount' => 250000, 'status' => 'success', 'reference_number' => 'REF12345', 'created_at' => now()->subHours(2)],
            ['user_id' => 1, 'type' => 'in', 'category' => 'lainnya', 'title' => 'Gaji Masuk', 'amount' => 8500000, 'status' => 'success', 'reference_number' => 'REF12346', 'created_at' => now()->subDays(1)],
            ['user_id' => 1, 'type' => 'out', 'category' => 'pembayaran', 'title' => 'Pembayaran PLN', 'amount' => 350000, 'status' => 'success', 'reference_number' => 'REF12347', 'created_at' => now()->subDays(2)],
            ['user_id' => 1, 'type' => 'out', 'category' => 'topup', 'title' => 'Top Up Gopay', 'amount' => 100000, 'status' => 'success', 'reference_number' => 'REF12348', 'created_at' => now()->subDays(3)],
            ['user_id' => 1, 'type' => 'in', 'category' => 'transfer', 'title' => 'Terima dari Salma', 'amount' => 200000, 'status' => 'success', 'reference_number' => 'REF12349', 'created_at' => now()->subDays(4)],
            ['user_id' => 1, 'type' => 'out', 'category' => 'lainnya', 'title' => 'Biaya Admin', 'amount' => 2500, 'status' => 'success', 'reference_number' => 'REF12350', 'created_at' => now()->subDays(5)],
        ];

        foreach ($transactions as $trx) {
            Transaction::create($trx);
        }
    }
}
