# FibreField Mobile App Deployment Guide

## Overview
FibreField has been configured as a hybrid mobile application using Capacitor, allowing deployment to Google Play Store while maintaining the existing React codebase.

## Prerequisites
1. **Android Studio** (latest version)
2. **Java JDK 17** or higher
3. **Node.js** v20.19+ or v22.12+
4. **Google Play Console Account** ($25 one-time fee)

## Project Structure
```
MobileApp/Capacitor/
├── src/              # React source code
├── dist/             # Built web assets
├── android/          # Android native project
├── capacitor.config.json
└── package.json
```

## Development Workflow

### 1. Install Dependencies
```bash
cd MobileApp/Capacitor
npm install
```

### 2. Build Web Assets
```bash
npm run build
```

### 3. Sync with Native Platform
```bash
npx cap sync android
```

### 4. Run on Device/Emulator
```bash
# Open in Android Studio
npm run android:open

# Or run directly (requires device/emulator)
npm run android:run
```

## Building for Google Play Store

### Step 1: Generate Signing Key
```bash
cd android
keytool -genkey -v -keystore release-key.keystore -alias key-alias -keyalg RSA -keysize 2048 -validity 10000
```
**IMPORTANT:** Keep this keystore file safe! You'll need it for all future updates.

### Step 2: Configure Gradle for Release
Edit `android/app/build.gradle`:
```gradle
android {
    ...
    signingConfigs {
        release {
            storeFile file('release-key.keystore')
            storePassword 'YOUR_STORE_PASSWORD'
            keyAlias 'key-alias'
            keyPassword 'YOUR_KEY_PASSWORD'
        }
    }
    buildTypes {
        release {
            signingConfig signingConfigs.release
            minifyEnabled true
            proguardFiles getDefaultProguardFile('proguard-android.txt'), 'proguard-rules.pro'
        }
    }
}
```

### Step 3: Build Release APK/AAB
```bash
# Build production web assets
npm run build:mobile

# Open Android Studio
npm run android:open

# In Android Studio:
# Build → Generate Signed Bundle/APK → Android App Bundle
```

### Step 4: Upload to Play Console
1. Go to [Google Play Console](https://play.google.com/console)
2. Create new application
3. Fill in app details:
   - App name: FibreField
   - Default language: English
   - App category: Business/Productivity
4. Upload AAB file in Production/Testing track
5. Complete store listing:
   - Description
   - Screenshots (phone & tablet)
   - Feature graphic
   - App icon
6. Set content rating
7. Configure pricing (Free)
8. Review and publish

## Key Features Enabled

### Native Capabilities
- **GPS/Location**: Track pole installation locations
- **Camera**: Capture installation photos
- **Offline Storage**: Work without internet connection
- **Network Status**: Sync when connection available
- **File System**: Store data locally

### Performance Optimizations
- Standalone display mode
- HTTPS scheme for security
- Native permissions configured
- PWA manifest included

## Testing Checklist
- [ ] Test on physical Android device
- [ ] Verify GPS location capture
- [ ] Test camera functionality
- [ ] Check offline mode operation
- [ ] Verify Firebase sync when online
- [ ] Test on different screen sizes
- [ ] Performance on low-end devices

## Updating the App

### Version Updates
1. Update version in `package.json`
2. Update versionCode & versionName in `android/app/build.gradle`
3. Build new release
4. Upload to Play Console

### Code Updates
```bash
# Make React changes
# Build and sync
npm run build:mobile
# Test thoroughly
npm run android:run
```

## Common Issues & Solutions

### Build Failures
- Ensure Java JDK 17+ installed
- Clear Gradle cache: `cd android && ./gradlew clean`
- Sync project: `npx cap sync android`

### Permission Issues
- All required permissions configured in AndroidManifest.xml
- Runtime permissions handled by Capacitor plugins

### Firebase Configuration
- Copy `google-services.json` to `android/app/`
- Ensure Firebase project matches app package name

## Support & Maintenance

### Updates Required
- Capacitor plugins: Check monthly for security updates
- React dependencies: Update quarterly
- Android SDK: Keep current with Play Store requirements

### Monitoring
- Use Firebase Crashlytics for crash reports
- Monitor Play Console for user feedback
- Track installation/uninstallation metrics

## Next Steps
1. Test app thoroughly on multiple devices
2. Prepare marketing materials for Play Store
3. Consider iOS version using same Capacitor setup
4. Implement app-specific features:
   - Push notifications for job assignments
   - Offline queue for data sync
   - Background location tracking

## Resources
- [Capacitor Documentation](https://capacitorjs.com/docs)
- [Google Play Console Help](https://support.google.com/googleplay/android-developer)
- [Android Developer Guide](https://developer.android.com/distribute/play-console)