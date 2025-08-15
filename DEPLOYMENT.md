# Vercel Deployment Guide

This guide will help you deploy the YouTube Explode Dart web app to Vercel.

## Prerequisites

1. **GitHub Account**: Make sure your code is pushed to a GitHub repository
2. **Vercel Account**: Sign up at [vercel.com](https://vercel.com)
3. **Flutter SDK**: Install Flutter with web support enabled

## Deployment Steps

### 1. Prepare Your Repository

Make sure your repository contains all the necessary files:
- `vercel.json` - Vercel configuration
- `build.sh` - Build script for Unix/Linux environments
- `build.bat` - Build script for Windows environments
- `package.json` - Project metadata
- `example/video_download_flutter/` - Flutter web app

### 2. Connect to Vercel

1. Go to [vercel.com](https://vercel.com) and sign in
2. Click "New Project"
3. Import your GitHub repository
4. Vercel will automatically detect the configuration

### 3. Configure Build Settings

Vercel will automatically detect the following settings from `vercel.json`:
- **Framework Preset**: Static Build
- **Build Command**: `bash build.sh`
- **Output Directory**: `web`
- **Install Command**: (auto-detected)

### 4. Environment Variables (Optional)

If you need any environment variables, you can add them in the Vercel dashboard:
- Go to your project settings
- Navigate to "Environment Variables"
- Add any required variables

### 5. Deploy

1. Click "Deploy" in the Vercel dashboard
2. Vercel will run the build process:
   - Install Flutter
   - Enable web support
   - Get dependencies
   - Build the Flutter web app
   - Copy build output to the `web` directory

### 6. Custom Domain (Optional)

1. Go to your project settings in Vercel
2. Navigate to "Domains"
3. Add your custom domain
4. Configure DNS settings as instructed

## Build Process

The build process includes:

1. **Flutter Installation**: Vercel will install Flutter if not present
2. **Web Support**: Enables Flutter web support
3. **Dependencies**: Runs `flutter pub get`
4. **Build**: Runs `flutter build web --release`
5. **Output**: Copies build files to the `web` directory

## Troubleshooting

### Common Issues

1. **Build Fails**: Check the build logs in Vercel dashboard
2. **Flutter Not Found**: The build script will install Flutter automatically
3. **Dependencies Issues**: Make sure `pubspec.yaml` is properly configured
4. **Web Support Not Enabled**: The build script enables web support automatically

### Debugging

1. **Check Build Logs**: Go to your project in Vercel dashboard and check the build logs
2. **Local Testing**: Test the build locally before deploying:
   ```bash
   cd example/video_download_flutter
   flutter pub get
   flutter build web --release
   ```

### Performance Optimization

1. **Enable Compression**: Vercel automatically compresses static assets
2. **CDN**: Vercel uses a global CDN for fast loading
3. **Caching**: Static assets are cached automatically

## Features

The deployed web app includes:

- **YouTube Video Information**: Display video details, duration, author, views
- **Stream Information**: Show available audio/video streams
- **Responsive Design**: Works on desktop and mobile devices
- **PWA Support**: Can be installed as a progressive web app
- **Modern UI**: Clean, modern interface with Material Design

## Limitations

- **No Direct Downloads**: Browser security prevents direct file downloads
- **CORS Restrictions**: Some YouTube APIs may have CORS limitations
- **Rate Limiting**: YouTube may rate limit requests

## Support

If you encounter issues:

1. Check the [Vercel documentation](https://vercel.com/docs)
2. Review the build logs in your Vercel dashboard
3. Test locally before deploying
4. Check the Flutter web documentation

## Updates

To update your deployment:

1. Push changes to your GitHub repository
2. Vercel will automatically trigger a new deployment
3. The new version will be deployed to the same URL

## Monitoring

Vercel provides:
- **Analytics**: Track page views and performance
- **Logs**: Monitor function executions and errors
- **Performance**: Monitor Core Web Vitals
- **Uptime**: Track application availability
