import 'package:flutter/material.dart';
import 'package:youtube_explode_dart/youtube_explode_dart.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'YouTube Downloader Web',
      theme: ThemeData(
        primarySwatch: Colors.red,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: MyHomePage(title: 'YouTube Video Downloader'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  MyHomePage({super.key, required this.title});

  final String title;

  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final textController = TextEditingController();
  bool isLoading = false;
  String statusMessage = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),
      body: Container(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Icon(
              Icons.video_library,
              size: 80,
              color: Colors.red,
            ),
            SizedBox(height: 20),
            Text(
              'YouTube Video Downloader',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Enter YouTube URL or Video ID',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
              ),
            ),
            SizedBox(height: 30),
            TextField(
              controller: textController,
              decoration: InputDecoration(
                hintText: 'https://www.youtube.com/watch?v=... or Video ID',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.link),
              ),
            ),
            SizedBox(height: 20),
            if (isLoading)
              CircularProgressIndicator()
            else
              ElevatedButton.icon(
                icon: Icon(Icons.download),
                label: Text('Get Video Info'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                ),
                onPressed: () async {
                  if (textController.text.trim().isEmpty) {
                    setState(() {
                      statusMessage = 'Please enter a YouTube URL or Video ID';
                    });
                    return;
                  }

                  setState(() {
                    isLoading = true;
                    statusMessage = 'Loading video information...';
                  });

                  try {
                    final yt = YoutubeExplode();
                    final id = VideoId(textController.text.trim());
                    final video = await yt.videos.get(id);

                    // Get available streams
                    final manifest = await yt.videos.streamsClient.getManifest(id);
                    
                    setState(() {
                      statusMessage = '''
Video Information:
Title: ${video.title}
Duration: ${video.duration}
Author: ${video.author}
Views: ${video.engagement.viewCount}

Available Streams:
- Audio Only: ${manifest.audioOnly.length} streams
- Video Only: ${manifest.videoOnly.length} streams
- Muxed: ${manifest.muxed.length} streams

Note: Direct download is not available in web version due to browser limitations.
                      ''';
                    });

                    yt.close();
                  } catch (e) {
                    setState(() {
                      statusMessage = 'Error: ${e.toString()}';
                    });
                  } finally {
                    setState(() {
                      isLoading = false;
                    });
                  }
                },
              ),
            SizedBox(height: 20),
            if (statusMessage.isNotEmpty)
              Container(
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey[300]!),
                ),
                child: Text(
                  statusMessage,
                  style: TextStyle(fontSize: 14),
                ),
              ),
            SizedBox(height: 20),
            Text(
              'Note: This web version shows video information only.\nFor downloading, use the mobile app version.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[500],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
