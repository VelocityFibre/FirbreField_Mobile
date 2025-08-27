# FibreField Android App - Installation Guide

## Quick Install for Testing

### Download the APK
The debug APK is available at: `MobileApp/Capacitor/android/app/build/outputs/apk/debug/app-debug.apk`

### Install on Your Android Phone

#### Prerequisites
1. Android phone running Android 5.0 (API 21) or higher
2. Enable installation from unknown sources

#### Steps to Install

1. **Enable Unknown Sources**
   - Go to **Settings** → **Security** (or **Privacy**)
   - Enable **"Unknown sources"** or **"Install unknown apps"**
   - On newer Android: Settings → Apps → Special access → Install unknown apps → Select your file manager/browser → Allow

2. **Transfer APK to Your Phone** (choose one method):
   
   **Option A - Direct Download:**
   - After pulling the latest code, navigate to the APK location
   - Email the APK to yourself or upload to Google Drive
   - Download on your phone and tap to install
   
   **Option B - USB Transfer:**
   - Connect phone via USB cable
   - Copy `app-debug.apk` to your phone's Downloads folder
   - Open file manager on phone, navigate to Downloads
   - Tap the APK file to install
   
   **Option C - Using ADB (for developers):**
   ```bash
   # Make sure USB debugging is enabled on your phone
   adb install MobileApp/Capacitor/android/app/build/outputs/apk/debug/app-debug.apk
   ```

3. **Launch the App**
   - The app will appear as "FibreField" in your app drawer
   - Icon will be the default Android icon (we'll customize this later)

### Building the APK Yourself

If you need to build a fresh APK after pulling changes:

```bash
# Navigate to the mobile app directory
cd MobileApp/Capacitor

# Install dependencies
npm install

# Build the web assets
npm run build

# Sync with Android
npx cap sync android

# Navigate to Android directory
cd android

# Build the debug APK (requires Java 17)
export JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64
./gradlew assembleDebug

# APK will be at: app/build/outputs/apk/debug/app-debug.apk
```

### Testing on Android Emulator

To test on the Android emulator:

```bash
# Start the emulator (from Android Studio or command line)
emulator -avd <your_avd_name>

# Install the APK
adb install app/build/outputs/apk/debug/app-debug.apk

# Or if you're in the android directory:
./gradlew installDebug
```

### Known Features in This Build
- ✅ Project selection
- ✅ GPS capture for pole locations
- ✅ Photo capture (before/after installation)
- ✅ Wizard workflow for pole installation
- ✅ Offline data storage
- ✅ Firebase sync when online
- ✅ Network status indicator
- ✅ Incomplete poles tracking

### Troubleshooting

**App won't install:**
- Make sure unknown sources is enabled
- Check you have enough storage space
- Try uninstalling any previous version first

**App crashes on launch:**
- Make sure you're running Android 5.0 or higher
- Clear app data/cache if it was previously installed
- Check logcat for errors: `adb logcat | grep -i fibrefield`

**Camera/GPS not working:**
- Grant all permissions when prompted
- Check Settings → Apps → FibreField → Permissions

### Testing Checklist
When testing, please verify:
- [ ] App launches without crashing
- [ ] Can select a project
- [ ] GPS location capture works
- [ ] Camera functionality works
- [ ] Can complete the wizard workflow
- [ ] Data persists when app is closed/reopened
- [ ] Network status indicator shows correct state
- [ ] Sync happens when network is available

### Feedback
Please report any issues with:
- Device model and Android version
- Steps to reproduce the issue
- Screenshots if possible
- Any error messages

## Version Info
- App Version: 1.0.0
- Build Date: 2024-01-27
- Package Name: com.velocityfibre.fibrefield
- Min Android Version: 5.0 (API 21)
- Target Android Version: 13 (API 33)