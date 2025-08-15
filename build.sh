#!/bin/bash

# Install Flutter if not already installed
if ! command -v flutter &> /dev/null; then
    echo "Flutter not found. Installing Flutter..."
    git clone https://github.com/flutter/flutter.git -b stable
    export PATH="$PATH:`pwd`/flutter/bin"
fi

# Enable web support
flutter config --enable-web

# Get dependencies
cd example/video_download_flutter
flutter pub get

# Build for web
flutter build web --release

# Copy build output to root for Vercel
cd ../..
mkdir -p web
cp -r example/video_download_flutter/build/web/* web/

echo "Build completed successfully!"
