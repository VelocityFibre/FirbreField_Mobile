@echo off
REM FibreField Android Testing Script for Windows

echo ======================================
echo     FibreField Android Test Runner
echo ======================================
echo.

REM Check if adb is available
where adb >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Android SDK not found. Please install Android Studio first.
    echo Download from: https://developer.android.com/studio
    echo.
    pause
    exit /b 1
)

REM Build the web app
echo Building web assets...
call npm run build
if %errorlevel% neq 0 (
    echo ERROR: Build failed. Please fix errors and try again.
    pause
    exit /b 1
)

REM Sync with Capacitor
echo.
echo Syncing with Android platform...
call npx cap sync android

REM Check for connected devices
echo.
echo Checking for devices...
adb devices | findstr /v "List of devices" | findstr /r /c:"device$" >nul
if %errorlevel% neq 0 (
    echo ERROR: No Android devices/emulators found.
    echo.
    echo To start an emulator:
    echo 1. Open Android Studio
    echo 2. Go to Tools - AVD Manager
    echo 3. Create/Start a virtual device
    echo.
    echo To use a real device:
    echo 1. Enable Developer Mode and USB Debugging
    echo 2. Connect via USB
    echo.
    set /p response="Open Android Studio now? (y/n): "
    if /i "%response%"=="y" (
        call npx cap open android
    )
    pause
    exit /b 0
)

echo Found Android devices:
adb devices
echo.

REM Run the app
echo Launching app on device...
call npx cap run android

echo.
echo App should now be running on your device/emulator!
echo.
echo Testing Checklist:
echo [ ] App launches without errors
echo [ ] Login/authentication works
echo [ ] Forms can be filled
echo [ ] Navigation works
echo [ ] Data saves properly
echo.
echo For detailed testing guide, see: LOCAL_TESTING_GUIDE.md
echo.
pause