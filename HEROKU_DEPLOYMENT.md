# Heroku Deployment Guide

This guide will help you deploy the YouTube Explode Dart web app to Heroku.

## Prerequisites

1. **Heroku Account**: Sign up at [heroku.com](https://heroku.com)
2. **Heroku CLI**: Install from [devcenter.heroku.com](https://devcenter.heroku.com/articles/heroku-cli)
3. **Git Repository**: Your code should be in a Git repository

## Files Created for Heroku

- `Procfile` - Tells Heroku how to run the app
- `app.json` - App configuration and buildpacks
- `heroku-build.sh` - Build script for Heroku
- `requirements.txt` - Python dependencies
- `runtime.txt` - Python version specification
- `package.json` - Updated with Heroku scripts

## Deployment Steps

### 1. Install Heroku CLI

```bash
# Windows (using installer)
# Download from: https://devcenter.heroku.com/articles/heroku-cli

# macOS
brew tap heroku/brew && brew install heroku

# Ubuntu/Debian
sudo snap install heroku --classic
```

### 2. Login to Heroku

```bash
heroku login
```

### 3. Create Heroku App

```bash
# Create a new app
heroku create your-app-name

# Or let Heroku generate a name
heroku create
```

### 4. Set Buildpacks

```bash
# Add Node.js buildpack
heroku buildpacks:add heroku/nodejs

# Add Python buildpack
heroku buildpacks:add heroku/python
```

### 5. Deploy to Heroku

```bash
# Add all files to git
git add .

# Commit changes
git commit -m "Add Heroku deployment configuration"

# Push to Heroku
git push heroku main
```

### 6. Open the App

```bash
heroku open
```

## Alternative: Deploy via GitHub

### 1. Connect GitHub Repository

1. Go to your Heroku dashboard
2. Select your app
3. Go to "Deploy" tab
4. Connect your GitHub repository
5. Enable automatic deploys

### 2. Manual Deploy

1. Select the branch you want to deploy
2. Click "Deploy Branch"

## Build Process

Heroku will automatically:

1. **Install Dependencies**: Run `npm install`
2. **Build Flutter App**: Execute `heroku-postbuild` script
3. **Install Flutter**: Download and setup Flutter
4. **Build Web App**: Run `flutter build web --release`
5. **Copy Files**: Move build output to `web` directory
6. **Start Server**: Run Python HTTP server

## Environment Variables

You can set environment variables in Heroku:

```bash
# Set environment variables
heroku config:set NODE_ENV=production

# View current config
heroku config
```

## Scaling

```bash
# Scale to multiple dynos
heroku ps:scale web=2

# Check current dynos
heroku ps
```

## Logs

```bash
# View logs
heroku logs --tail

# View recent logs
heroku logs -n 200
```

## Troubleshooting

### Common Issues

1. **Build Fails**: Check logs with `heroku logs --tail`
2. **Flutter Not Found**: The build script installs Flutter automatically
3. **Port Issues**: Heroku sets `$PORT` environment variable automatically
4. **Memory Issues**: Upgrade to a larger dyno if needed

### Debugging

```bash
# Run bash on Heroku
heroku run bash

# Check buildpack versions
heroku buildpacks

# Restart app
heroku restart
```

## Performance Optimization

1. **Enable Caching**: The app uses Heroku's caching
2. **CDN**: Consider using a CDN for static assets
3. **Compression**: Enable gzip compression

## Monitoring

Heroku provides:
- **Logs**: Real-time application logs
- **Metrics**: Performance and resource usage
- **Alerts**: Set up alerts for errors
- **Add-ons**: Various monitoring add-ons

## Cost Optimization

- **Free Tier**: No longer available, starts at $7/month
- **Hobby Dyno**: $7/month for basic usage
- **Standard Dynos**: $25/month and up

## Updates

To update your deployment:

```bash
# Push changes to Heroku
git push heroku main

# Or if using GitHub integration
# Just push to your GitHub repository
```

## Support

If you encounter issues:

1. Check the [Heroku documentation](https://devcenter.heroku.com/)
2. Review the build logs: `heroku logs --tail`
3. Test locally before deploying
4. Check the Flutter web documentation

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
- **Dyno Sleep**: Free dynos sleep after 30 minutes of inactivity
