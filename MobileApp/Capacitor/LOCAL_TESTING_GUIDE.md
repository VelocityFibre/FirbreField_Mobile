# FibreField Local Testing & Play Store Deployment

## Phase 1: Local Testing on Emulator

### Step 1: Install Android Studio
1. Download from: https://developer.android.com/studio
2. Install with default settings
3. Launch Android Studio once to complete setup

### Step 2: Set Up Emulator
1. Open Android Studio
2. Go to **Tools → AVD Manager** (Android Virtual Device)
3. Click **Create Virtual Device**
4. Choose device: **Pixel 6** (good for testing)
5. Select system image: **API 33 (Android 13)** or latest
6. Name it: "FibreField Test Device"
7. Click **Finish**

### Step 3: Test App on Emulator
```bash
cd MobileApp/Capacitor

# 1. Build the web assets
npm run build

# 2. Sync with Android
npx cap sync android

# 3. Open in Android Studio
npx cap open android

# 4. In Android Studio:
#    - Wait for Gradle sync to complete
#    - Select "FibreField Test Device" from device dropdown
#    - Click green Run button (▶️)
```

### What to Test on Emulator:
- [ ] App launches without crashes
- [ ] Login/authentication works
- [ ] Forms can be filled and submitted
- [ ] Navigation between screens
- [ ] Firebase connection (if online)
- [ ] Basic UI responsiveness

### Emulator Limitations (won't work):
- Real GPS (uses fake location)
- Real camera (uses virtual camera)
- Actual network disconnection

## Phase 2: Test on Real Device (Recommended)

### Enable Developer Mode on Android Phone:
1. Go to **Settings → About Phone**
2. Tap **Build Number** 7 times
3. Go back to **Settings → Developer Options**
4. Enable **USB Debugging**

### Install on Phone:
```bash
# Connect phone via USB
# Make sure phone appears in:
adb devices

# Run on connected device
npx cap run android --target [DEVICE_ID]
```

### Test Critical Features:
- [ ] GPS location accuracy
- [ ] Camera photo capture
- [ ] Offline mode (airplane mode)
- [ ] Data sync when reconnected
- [ ] Performance on real hardware

## Phase 3: Prepare for Play Store

### 1. Fix Any Issues Found
Common fixes needed:
```bash
# If app crashes on launch:
npx cap sync android
cd android && ./gradlew clean

# If permissions not working:
# Check AndroidManifest.xml has all permissions

# If Firebase not connecting:
# Add google-services.json to android/app/
```

### 2. Update App Details
```javascript
// In capacitor.config.json - update if needed
{
  "appId": "com.velocityfibre.fibrefield",  // Cannot change after publishing!
  "appName": "FibreField",
  "version": "1.0.0"
}
```

### 3. Generate Release Signing Key
```bash
cd android
keytool -genkey -v -keystore fibrefield-release.keystore \
  -alias fibrefield -keyalg RSA -keysize 2048 -validity 10000

# You'll be asked for:
# - Keystore password (save this!)
# - Your name
# - Organization: Velocity Fibre
# - City, State, Country
# - Key password (can be same as keystore password)
```

**⚠️ CRITICAL: Back up this keystore file! Without it, you cannot update your app!**

### 4. Configure Gradle for Signing
Create `android/key.properties`:
```properties
storePassword=YOUR_STORE_PASSWORD
keyPassword=YOUR_KEY_PASSWORD
keyAlias=fibrefield
storeFile=fibrefield-release.keystore
```

Add to `.gitignore`:
```
android/key.properties
android/*.keystore
```

### 5. Build Release AAB
```bash
# In Android Studio:
# Build → Generate Signed Bundle/APK
# Choose: Android App Bundle (AAB)
# Use your keystore credentials
# Build Type: release
# Output: android/app/release/app-release.aab
```

## Phase 4: Upload to Google Play Store

### 1. Create Developer Account
- Go to: https://play.google.com/console
- Pay $25 one-time registration fee
- Complete tax and identity verification

### 2. Create New App
- Click **Create App**
- App name: **FibreField**
- Default language: **English (US)**
- App type: **App**
- Category: **Business** or **Productivity**
- Free/Paid: **Free**

### 3. Complete Store Listing
Required assets:
- **App icon**: 512x512px PNG
- **Feature graphic**: 1024x500px
- **Phone screenshots**: At least 2 (use emulator)
- **Tablet screenshots**: Optional but recommended
- **Short description**: Max 80 characters
- **Full description**: Max 4000 characters

Example descriptions:
```
Short: Field data capture for fiber optic pole installations

Full: FibreField streamlines pole installation workflow for field technicians. 
Features:
• Offline data capture
• GPS location tracking  
• Photo documentation
• Real-time sync with office
• Works without internet connection
Perfect for fiber optic infrastructure teams.
```

### 4. Content Rating
- Complete questionnaire (likely PEGI 3 / Everyone)
- No violence, gambling, or adult content

### 5. Initial Release
- Choose **Production** or **Internal Testing** track
- Upload your AAB file
- Add release notes
- Review and rollout

### 6. Review Process
- Initial review: 2-24 hours typically
- May take up to 7 days for new developer accounts
- You'll get email when approved/rejected

## Quick Test Commands

```bash
# Full test cycle
cd MobileApp/Capacitor
npm run build && npx cap sync android && npx cap run android

# Open in Android Studio
npx cap open android

# Check for issues
cd android && ./gradlew clean && ./gradlew build
```

## Troubleshooting

### Emulator Won't Start
- Ensure virtualization enabled in BIOS
- Try different API level
- Allocate more RAM to emulator

### App Crashes on Launch
```bash
# Check logs
adb logcat | grep -i capacitor

# Clean rebuild
cd android && ./gradlew clean
cd .. && npx cap sync android
```

### Build Errors
```bash
# Update dependencies
npm update
npx cap update android

# Clear caches
cd android
./gradlew clean
rm -rf .gradle
cd ..
```

## Ready to Deploy?
Once tested successfully on emulator AND real device:
1. ✅ All features working
2. ✅ No crashes or errors
3. ✅ Signing key generated and backed up
4. ✅ Play Console account ready
5. ✅ Store assets prepared

Then proceed with Play Store upload!