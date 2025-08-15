# YouTube Explode Dart

A port in dart of the youtube explode library. Supports several API functions without the need of Youtube API Key.

## Features

- Video information extraction
- Stream manifest retrieval
- Playlist handling
- Search functionality
- Channel information
- Closed captions support
- Comments retrieval

## Installation

Add this to your package's `pubspec.yaml` file:

```yaml
dependencies:
  youtube_explode_dart: ^2.5.2
```

## Usage

```dart
import 'package:youtube_explode_dart/youtube_explode_dart.dart';

void main() async {
  final yt = YoutubeExplode();
  
  // Get video info
  final video = await yt.videos.get('https://www.youtube.com/watch?v=dQw4w9WgXcQ');
  print('Title: ${video.title}');
  
  // Get streams
  final manifest = await yt.videos.streamsClient.getManifest(video.id);
  final audioStream = manifest.audioOnly.last;
  
  yt.close();
}
```

## Deployment Options

This project supports deployment to multiple platforms:

### Vercel Deployment

This project is configured for Vercel deployment with a web interface for YouTube video information retrieval.

#### Deployment Steps:

1. **Fork or clone this repository**
2. **Connect to Vercel:**
   - Go to [vercel.com](https://vercel.com)
   - Import your GitHub repository
   - Vercel will automatically detect the configuration

3. **Automatic Deployment:**
   - The `vercel.json` file is already configured
   - The `build.sh` script will handle Flutter web build
   - Your app will be deployed automatically

### Heroku Deployment

This project is also configured for Heroku deployment.

#### Deployment Steps:

1. **Install Heroku CLI:**
   ```bash
   # Windows: Download from heroku.com
   # macOS: brew install heroku
   # Ubuntu: sudo snap install heroku --classic
   ```

2. **Login and Deploy:**
   ```bash
   heroku login
   heroku create your-app-name
   heroku buildpacks:add heroku/nodejs
   heroku buildpacks:add heroku/python
   git push heroku main
   heroku open
   ```

3. **Alternative GitHub Integration:**
   - Connect your GitHub repository in Heroku dashboard
   - Enable automatic deploys

For detailed instructions, see:
- [Vercel Deployment Guide](DEPLOYMENT.md)
- [Heroku Deployment Guide](HEROKU_DEPLOYMENT.md)

### Web App Features:

- YouTube video information display
- Stream availability information
- Responsive web interface
- PWA support

### Local Development:

```bash
# Install Flutter
flutter config --enable-web

# Navigate to the Flutter app
cd example/video_download_flutter

# Get dependencies
flutter pub get

# Run web app locally
flutter run -d chrome

# Build for production
flutter build web --release
```

### Important Notes:

- The web version shows video information only (no direct downloads due to browser limitations)
- For full download functionality, use the mobile app version
- The web app is optimized for serverless environments

## Examples

Check the `example/` directory for complete usage examples:

- `video_download.dart` - Basic video download example
- `video_download_flutter/` - Complete Flutter app with web support

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

