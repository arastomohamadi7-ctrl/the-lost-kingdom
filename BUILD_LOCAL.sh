#!/bin/sh
# اجرای محلی (اگر JDK17 + Android SDK نصب بود)
set -e
gradle assembleDebug
echo "APK: app/build/outputs/apk/debug/app-debug.apk"
