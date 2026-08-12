# TeppanGo

TeppanGo adalah aplikasi mobile demo untuk pemesanan layanan home service teppanyaki. Project dibuat sebagai UAS Mobile Programming dengan tema marketing/sales F&B.

## Fitur
- Splash screen dan navigasi bawah.
- Dashboard statistik booking: total, pendapatan, rata-rata, tertinggi, dan terendah.
- Daftar serta detail paket.
- Form booking dan kalkulasi estimasi harga otomatis.
- Akses Google Maps melalui URL lokasi latitude/longitude.
- Riwayat dan status booking.
- Tombol kontak WhatsApp.
- Provider sebagai state management.
- Tidak menggunakan fingerprint.

## Menjalankan project
1. Install Flutter SDK versi stabil.
2. Buka folder project pada VS Code atau Android Studio.
3. Jalankan `flutter pub get`.
4. Jalankan `flutter run` pada emulator/perangkat Android.

## Build APK
```bash
flutter build apk --release
```
Hasil APK terdapat pada `build/app/outputs/flutter-apk/app-release.apk`.

## Catatan data
Harga, paket, nomor WhatsApp, lokasi, dan data booking dalam aplikasi adalah data simulasi untuk kepentingan akademik. Ubah sesuai kebutuhan sebelum presentasi.
