# Paket Build APK Android — bibit

Paket ini berisi kode `www/index.html` yang sudah disesuaikan dengan nama aplikasi **bibit** dan logo gambar pilihan Anda (termasuk icon 512x512 & 192x192).

## Cara 1: Build APK Otomatis di Cloud via GitHub Actions (Tanpa Android Studio)
1. Buat repository baru di GitHub.
2. Ekstrak file ZIP ini dan upload semua isinya (termasuk folder `.github/workflows/build-apk.yml`).
3. Buka tab **Actions** di GitHub dan jalankan workflow **Build bibit Android APK**.
4. Setelah selesai (±2 menit), unduh file **bibit-debug-apk** (berisi `app-debug.apk`) dan install langsung di HP Android Anda!

## Cara 2: Build APK Lokal (Menggunakan Node.js + Android Studio / JDK 17)
```bash
npm install
npx cap add android
npx capacitor-assets generate --android
npx cap sync android
cd android
./gradlew assembleDebug
```
File APK hasil build akan berada di:
`android/app/build/outputs/apk/debug/app-debug.apk`
