#!/bin/bash

# FibreField Android Testing Script
echo "🚀 FibreField Android Test Runner"
echo "================================="

# Check if Android Studio is installed
if ! command -v adb &> /dev/null; then
    echo "❌ Android SDK not found. Please install Android Studio first."
    echo "Download from: https://developer.android.com/studio"
    exit 1
fi

# Build the web app
echo "📦 Building web assets..."
npm run build

if [ $? -ne 0 ]; then
    echo "❌ Build failed. Please fix errors and try again."
    exit 1
fi

# Sync with Capacitor
echo "🔄 Syncing with Android platform..."
npx cap sync android

# Check for connected devices/emulators
echo "📱 Checking for devices..."
devices=$(adb devices | grep -v "List" | grep -v "^$")

if [ -z "$devices" ]; then
    echo "❌ No Android devices/emulators found."
    echo ""
    echo "To start an emulator:"
    echo "1. Open Android Studio"
    echo "2. Go to Tools → AVD Manager"
    echo "3. Create/Start a virtual device"
    echo ""
    echo "To use a real device:"
    echo "1. Enable Developer Mode & USB Debugging"
    echo "2. Connect via USB"
    echo ""
    read -p "Open Android Studio now? (y/n): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        npx cap open android
    fi
    exit 0
fi

echo "✅ Found devices:"
echo "$devices"
echo ""

# Run the app
echo "🎯 Launching app on device..."
npx cap run android

echo ""
echo "✅ App should now be running on your device/emulator!"
echo ""
echo "Testing Checklist:"
echo "[ ] App launches without errors"
echo "[ ] Login/authentication works" 
echo "[ ] Forms can be filled"
echo "[ ] Navigation works"
echo "[ ] Data saves properly"
echo ""
echo "For detailed testing guide, see: LOCAL_TESTING_GUIDE.md"