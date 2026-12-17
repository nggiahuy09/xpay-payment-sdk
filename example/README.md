# XPay SDK Demo

A minimal host app for the XPay payment SDK. It uses only the public API in `package:xpay_payment_sdk/xpay_payment_sdk.dart`.

## Run

```bash
flutter run --dart-define=XPAY_BASE_URL=<sandbox base url> --dart-define=XPAY_SESSION_JSON='<payment-session response JSON>'
```

Both values can also be typed into the app. The base URL must belong to the same environment as the backend that opened the session. A session lasts 15 minutes and covers one ride, so get a new one from your backend for each payment.

## What it shows

1. Initializing the SDK with an environment, a language and a log callback, and initializing again when the base URL or the language changes.
2. Starting a payment with `XPayPaymentRequest.fromSession` and printing the `XPayPaymentResult`.
3. What `fetchSession` does when the session expires: return a renewed session JSON you pasted, throw, hang, or not be passed at all.
4. The SDK's business events from `onLog`.

NFC tap needs a real Android phone with NFC.
