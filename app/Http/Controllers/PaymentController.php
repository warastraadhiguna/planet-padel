<?php

namespace App\Http\Controllers;

use App\Models\Payment;
use App\Models\Receipt;
use App\Services\ReceiptPaidEmailService;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class PaymentController extends Controller
{
    public function __construct(private ReceiptPaidEmailService $receiptPaidEmailService)
    {
    }

    /**
     * Store a newly created resource in storage.
     *
     * @return mixed
     */
    public function store(Request $request)
    {
        try {

            DB::beginTransaction();

            $value = $request->input("value");
            $payment = $request->input("payment");
            $receiptId = $request->input("receipt_id");
            $data = [
                "receipt_id" => $receiptId,
                "user_id" => auth()->user()->id,
                "value" => $value
            ];
            if($value == $payment) {
                $receipt = Receipt::find($receiptId);
                $previousStatus = $receipt->status;
                $receipt->update(["status" => "2"]);
            }

            Payment::create($data);
            DB::commit();

            if (isset($receipt, $previousStatus)) {
                $this->receiptPaidEmailService->sendIfPaid($receipt, $previousStatus);
            }

            return "";
        } catch(\Throwable $e) {
            DB::rollback();
            return $e->getMessage();
        }
    }

    /**
     * Remove the specified resource from storage.
     *
     * @param  int  $id
     * @return mixed
     */
    public function destroy($id)
    {
        try {
            $payment = Payment::find($id);

            $payment->delete();
            return "";
        } catch(\Throwable $e) {
            return $e->getMessage();
        }
    }
}
