<?php

namespace App\Services;

use App\Models\Receipt;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\Mail;

class ReceiptPaidEmailService
{
    public function sendIfPaid(Receipt $receipt, ?string $previousStatus = null): void
    {
        $receipt->refresh();

        if ($receipt->status !== '2' || $previousStatus === '2') {
            return;
        }

        if (! filter_var($receipt->email, FILTER_VALIDATE_EMAIL)) {
            return;
        }

        try {
            $receipt->loadMissing(
                'payments',
                'receiptDetails.schedule.operationalTime',
                'receiptDetails.schedule.court.building'
            );

            $total = $receipt->receiptDetails->sum('price');
            $paymentTotal = $receipt->payments->sum('value');
            $firstDetail = $receipt->receiptDetails->first();
            $building = $firstDetail ? $firstDetail->schedule->court->building : null;

            Mail::send('emails.receipt-paid', [
                'receipt' => $receipt,
                'building' => $building,
                'total' => $total,
                'paymentTotal' => $paymentTotal,
                'paidTotal' => $total - $receipt->discount,
            ], function ($message) use ($receipt) {
                $message->to($receipt->email, $receipt->name)
                    ->subject('Pembayaran Booking Planet Padel Lunas - ' . $receipt->number);
            });
        } catch (\Throwable $e) {
            Log::error('Gagal mengirim email pembayaran lunas.', [
                'receipt_id' => $receipt->id,
                'receipt_number' => $receipt->number,
                'email' => $receipt->email,
                'error' => $e->getMessage(),
            ]);
        }
    }
}
