@echo off
echo Building Flutter web app for Vercel deployment...

REM Enable web support
flutter config --enable-web

REM Navigate to the Flutter app
cd example\video_download_flutter

REM Get dependencies
flutter pub get

REM Build for web
flutter build web --release

REM Copy build output to root for Vercel
cd ..\..
if not exist web mkdir web
xcopy /E /I /Y example\video_download_flutter\build\web\* web\

echo Build completed successfully!
