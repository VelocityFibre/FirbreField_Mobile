# Quick APK Build Guide for Google Play Store

## Current Issue
The local build environment has JDK compatibility issues. Here are two quick solutions:

## Option 1: Use Android Studio (Fastest)
1. Open Android Studio
2. Open the project: `/home/louisdup/VF/Apps/FibreField/MobileApp/Capacitor/android`
3. Wait for Gradle sync to complete
4. In the menu: Build → Generate Signed Bundle/APK
5. Choose APK
6. Create new keystore or use existing:
   - Keystore path: Choose location
   - Password: Create secure password
   - Key alias: fibrefield
   - Key password: Same or different password
   - Validity: 25 years
   - Fill in certificate info (your organization details)
7. Choose release build variant
8. Build APK

## Option 2: Install Java 17 and Build
```bash
# Install Java 17
sudo apt-get update
sudo apt-get install -y openjdk-17-jdk

# Set Java 17 as default
sudo update-alternatives --config java
# Select Java 17

# Build APK
cd /home/louisdup/VF/Apps/FibreField/MobileApp/Capacitor/android
export JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64
./gradlew assembleDebug

# For release build (requires keystore)
./gradlew assembleRelease
```

## Option 3: Quick Testing APK (Unsigned)
The debug APK can be used for testing on devices with developer mode:
```bash
# Current directory already has built assets
# Try to find any existing APK
find . -name "*.apk" -type f 2>/dev/null
```

## Uploading to Google Play Store

### Prerequisites
1. Google Play Developer Account ($25 one-time fee)
2. Signed APK or AAB file

### Steps for First Upload
1. Go to https://play.google.com/console
2. Create new app
3. Fill in app details:
   - App name: FibreField
   - Default language: English
   - App or game: App
   - Free or paid: Free
4. Complete Store listing:
   - Short description (80 chars)
   - Full description (4000 chars)
   - App icon (512x512)
   - Feature graphic (1024x500)
   - Screenshots (minimum 2)
5. Go to Testing → Internal testing
6. Create new release
7. Upload your signed APK
8. Add testers' email addresses
9. Save and review
10. Start rollout to internal testing

### Quick Test Without Play Store
For immediate testing on Android devices:
1. Build debug APK (unsigned)
2. Enable "Install from unknown sources" on Android device
3. Transfer APK to device via:
   - Email
   - Google Drive
   - USB cable
   - ADB: `adb install app-debug.apk`

## Current App Details
- Package name: com.velocityfibre.fibrefield
- Version: 1.0.0
- Min SDK: 21 (Android 5.0)
- Target SDK: 33 (Android 13)

## Next Steps
1. Fix the JDK issue by installing Java 17
2. Generate a signed APK
3. Upload to Play Console for internal testing
4. Share testing link with team