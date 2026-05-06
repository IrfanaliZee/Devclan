#!/bin/bash
# ============================================================
# DevClan Flutter App — Build & Setup Script
# ============================================================

echo "🚀 DevClan Build Script"
echo "========================"

# Step 1: Check Flutter installation
if ! command -v flutter &> /dev/null; then
    echo "❌ Flutter not found. Install from https://flutter.dev"
    exit 1
fi

echo "✅ Flutter found: $(flutter --version | head -1)"

# Step 2: Install dependencies
echo ""
echo "📦 Installing dependencies..."
flutter pub get

# Step 3: Download Sora fonts (if wget available)
echo ""
echo "🎨 Setting up fonts..."
mkdir -p assets/fonts

# Step 4: Clean build
echo ""
echo "🧹 Cleaning previous build..."
flutter clean
flutter pub get

# Step 5: Build APK (debug)
echo ""
echo "🔨 Building Debug APK..."
flutter build apk --debug

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ APK built successfully!"
    echo "📁 Location: build/app/outputs/flutter-apk/app-debug.apk"
else
    echo "❌ Build failed. Check errors above."
fi

# Step 6: Build Release APK
echo ""
echo "🔨 Building Release APK..."
flutter build apk --release

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ Release APK built successfully!"
    echo "📁 Location: build/app/outputs/flutter-apk/app-release.apk"
fi

echo ""
echo "Done! 🎉"
