# Pune Service Hub — Android starter

This is a Flutter starter project for a multilingual home-services business app (Marathi, Hindi, English).

## Included in this starter
- Customer booking demo
- Worker view with assigned-job status updates
- Admin view with demo worker list and job assignment
- Marathi / Hindi / English language selector
- Service categories: cleaning, electrician, plumbing, painting, false ceiling

## Important limitations
This is a local prototype only. Data is held in app memory and disappears when the app restarts.
It does NOT yet include real accounts, cloud database, push notifications, payment gateway, maps,
production security, or a signed release APK. Do not use it for real customer bookings yet.

## Build an Android debug APK
1. Install Flutter SDK and Android Studio on a computer.
2. Extract this folder.
3. In this folder run:
   - `flutter pub get`
   - `flutter run` (test on an Android phone or emulator)
   - `flutter build apk --debug`
4. The debug APK will be at `build/app/outputs/flutter-apk/app-debug.apk`.

## Next production phase
Create a Firebase project, configure Android with FlutterFire, and add:
- Firebase Authentication: separate customer, worker and admin accounts
- Cloud Firestore: workers, skills, bookings, assignments, payment records
- Firebase Cloud Messaging: booking and job notifications
- Server-side role checks and Firestore security rules
- Payment gateway integration only after business/KYC setup
- Admin web dashboard and worker/customer release builds

Before launch, add privacy policy, terms, worker verification, pricing, cancellation/refund policy,
and test on real devices.
