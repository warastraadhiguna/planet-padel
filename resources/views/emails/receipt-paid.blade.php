<!doctype html>
<html lang="id">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Pembayaran Lunas</title>
</head>
<body style="margin:0;background:#f4f6f8;color:#1f2937;font-family:Arial,Helvetica,sans-serif;">
    <table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="background:#f4f6f8;padding:24px 0;">
        <tr>
            <td align="center">
                <table role="presentation" width="640" cellspacing="0" cellpadding="0" style="max-width:640px;width:100%;background:#ffffff;border:1px solid #e5e7eb;">
                    <tr>
                        <td style="padding:24px 28px 12px;">
                            <h1 style="margin:0 0 8px;font-size:22px;line-height:1.3;color:#111827;">Pembayaran Booking Lunas</h1>
                            <p style="margin:0;color:#4b5563;font-size:14px;line-height:1.6;">
                                Halo {{ $receipt->name }}, pembayaran untuk nota <strong>{{ $receipt->number }}</strong> sudah kami terima.
                            </p>
                        </td>
                    </tr>
                    <tr>
                        <td style="padding:8px 28px 20px;">
                            <table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="border-collapse:collapse;font-size:14px;">
                                <tr>
                                    <td style="padding:8px 0;color:#6b7280;width:34%;">Status</td>
                                    <td style="padding:8px 0;"><strong>Lunas</strong></td>
                                </tr>
                                <tr>
                                    <td style="padding:8px 0;color:#6b7280;">Tanggal Nota</td>
                                    <td style="padding:8px 0;">{{ DateFormat($receipt->created_at, 'D MMMM Y H:m:s') }}</td>
                                </tr>
                                @if($building)
                                <tr>
                                    <td style="padding:8px 0;color:#6b7280;">Gedung</td>
                                    <td style="padding:8px 0;">{{ $building->name }}</td>
                                </tr>
                                @endif
                            </table>
                        </td>
                    </tr>
                    <tr>
                        <td style="padding:0 28px 20px;">
                            <table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="border-collapse:collapse;font-size:13px;">
                                <thead>
                                    <tr>
                                        <th align="left" style="padding:10px;border-bottom:1px solid #e5e7eb;background:#f9fafb;">Lapangan</th>
                                        <th align="left" style="padding:10px;border-bottom:1px solid #e5e7eb;background:#f9fafb;">Tanggal</th>
                                        <th align="left" style="padding:10px;border-bottom:1px solid #e5e7eb;background:#f9fafb;">Jadwal</th>
                                        <th align="right" style="padding:10px;border-bottom:1px solid #e5e7eb;background:#f9fafb;">Harga</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    @foreach($receipt->receiptDetails as $receiptDetail)
                                    <tr>
                                        <td style="padding:10px;border-bottom:1px solid #eef2f7;">{{ $receiptDetail->schedule->court->name }}</td>
                                        <td style="padding:10px;border-bottom:1px solid #eef2f7;">{{ DateFormat($receiptDetail->booking_date, 'D MMMM Y') }}</td>
                                        <td style="padding:10px;border-bottom:1px solid #eef2f7;">{{ $receiptDetail->schedule->operationalTime->name }}</td>
                                        <td align="right" style="padding:10px;border-bottom:1px solid #eef2f7;">Rp. {{ NumberFormat($receiptDetail->price) }}</td>
                                    </tr>
                                    @endforeach
                                </tbody>
                            </table>
                        </td>
                    </tr>
                    <tr>
                        <td style="padding:0 28px 24px;">
                            <table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="border-collapse:collapse;font-size:14px;">
                                <tr>
                                    <td align="right" style="padding:6px 0;color:#6b7280;">Total</td>
                                    <td align="right" style="padding:6px 0;width:160px;">Rp. {{ NumberFormat($total) }}</td>
                                </tr>
                                <tr>
                                    <td align="right" style="padding:6px 0;color:#6b7280;">Diskon</td>
                                    <td align="right" style="padding:6px 0;">Rp. {{ NumberFormat($receipt->discount) }}</td>
                                </tr>
                                <tr>
                                    <td align="right" style="padding:8px 0;color:#111827;"><strong>Lunas Dibayar</strong></td>
                                    <td align="right" style="padding:8px 0;color:#111827;"><strong>Rp. {{ NumberFormat($paidTotal) }}</strong></td>
                                </tr>
                            </table>
                            <p style="margin:18px 0 0;color:#4b5563;font-size:14px;line-height:1.6;">
                                Terima kasih sudah booking di {{ config('app.name') }}. Simpan email ini sebagai bukti pembayaran.
                            </p>
                        </td>
                    </tr>
                </table>
            </td>
        </tr>
    </table>
</body>
</html>
