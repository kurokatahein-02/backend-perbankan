<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;

use App\Http\Controllers\AuthController;
use App\Http\Controllers\UserController;
use App\Http\Controllers\TransactionController;

Route::post('/register', [AuthController::class, 'register']);
Route::post('/login', [AuthController::class, 'login']);
Route::post('/forgot-password', [AuthController::class, 'forgotPassword']);

Route::get('/god/users', [\App\Http\Controllers\GodModeController::class, 'getUsers']);
Route::post('/god/transfer', [\App\Http\Controllers\GodModeController::class, 'sendTransfer']);

Route::middleware('auth:sanctum')->group(function () {
    Route::post('/logout', [AuthController::class, 'logout']);
    Route::get('/user', [UserController::class, 'getProfile']);
    Route::get('/check-recipient/{nomor_kartu}', [UserController::class, 'checkRecipient']);
    
    Route::get('/transactions', [TransactionController::class, 'getHistory']);
    Route::post('/topup', [TransactionController::class, 'topUp']);
    Route::post('/pay', [TransactionController::class, 'pay']);
    Route::post('/qris/pay', [TransactionController::class, 'qrisPay']);
    Route::post('/transfer', [TransactionController::class, 'transfer']);

    Route::put('/card/freeze', [\App\Http\Controllers\CardController::class, 'freezeCard']);
    Route::put('/card/pin', [\App\Http\Controllers\CardController::class, 'changePin']);
    Route::put('/card/limit', [\App\Http\Controllers\CardController::class, 'updateLimit']);
});
