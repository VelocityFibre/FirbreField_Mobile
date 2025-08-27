#!/bin/bash

echo "Building APK with workaround for JDK issues..."

# Set Java environment
export JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64
export PATH=$JAVA_HOME/bin:$PATH

# Check if Java 17 is installed
if [ ! -d "$JAVA_HOME" ]; then
    echo "Java 17 not found. Installing..."
    sudo apt-get update
    sudo apt-get install -y openjdk-17-jdk
fi

# Clean build cache
./gradlew --stop
rm -rf ~/.gradle/caches/transforms-3/

# Build debug APK
echo "Building Debug APK..."
./gradlew assembleDebug

if [ $? -eq 0 ]; then
    echo "✅ Debug APK built successfully!"
    echo "📱 APK location: app/build/outputs/apk/debug/app-debug.apk"
    ls -lh app/build/outputs/apk/debug/
else
    echo "❌ Build failed. Trying alternative approach..."
    
    # Alternative: Use bundletool for AAB generation
    echo "Building App Bundle instead..."
    ./gradlew bundleDebug
    
    if [ $? -eq 0 ]; then
        echo "✅ App Bundle built successfully!"
        echo "📦 AAB location: app/build/outputs/bundle/debug/app-debug.aab"
        ls -lh app/build/outputs/bundle/debug/
    fi
fi