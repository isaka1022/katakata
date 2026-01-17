#!/bin/bash

APP_NAME="Katakata"
OUTPUT_DIR="."
APP_BUNDLE="$OUTPUT_DIR/$APP_NAME.app"
EXECUTABLE_NAME="Katakata"

echo "Building $APP_NAME..."
swift build -c release

if [ $? -ne 0 ]; then
    echo "Build failed."
    exit 1
fi

echo "Creating App Bundle Structure..."
rm -rf "$APP_BUNDLE"
mkdir -p "$APP_BUNDLE/Contents/MacOS"
mkdir -p "$APP_BUNDLE/Contents/Resources"

# Copy Executable
cp ".build/release/$EXECUTABLE_NAME" "$APP_BUNDLE/Contents/MacOS/$EXECUTABLE_NAME"

# Copy Info.plist
cp "Info.plist" "$APP_BUNDLE/Contents/Info.plist"

# (Optional) Code Signing - Ad-hoc for local testing
echo "Code signing (Ad-hoc)..."
codesign --force --deep --sign - "$APP_BUNDLE"

echo "Done! App created at $APP_BUNDLE"
echo "You can move this to your Applications folder."
echo "Note: For App Store, you will need to sign with a valid Apple Developer Certificate."
