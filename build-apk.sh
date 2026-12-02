#!/usr/bin/env bash
set -e
npm install
npx cap add android || true
npx capacitor-assets generate --android || true
npx cap sync android
cd android
chmod +x gradlew
./gradlew assembleDebug
echo "APK siap di: android/app/build/outputs/apk/debug/app-debug.apk"
