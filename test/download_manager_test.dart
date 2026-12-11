import 'package:flutter_test/flutter_test.dart';
import 'package:mediaflow/download_manager.dart';

void main() {
  group('DownloadManager.downloadMedia', () {
    test('routes youtube.com URLs to the YouTube downloader', () async {
      final result = await DownloadManager.downloadMedia(
        'https://www.youtube.com/watch?v=dQw4w9WgXcQ',
      );
      expect(result, contains('YouTube'));
    });

    test('routes youtu.be short links to the YouTube downloader', () async {
      final result = await DownloadManager.downloadMedia(
        'https://youtu.be/dQw4w9WgXcQ',
      );
      expect(result, contains('YouTube'));
    });

    test('routes instagram.com URLs to the Instagram downloader', () async {
      final result = await DownloadManager.downloadMedia(
        'https://www.instagram.com/p/abc123/',
      );
      expect(result, contains('Instagram'));
    });

    test('rejects unsupported platforms', () {
      expect(
        DownloadManager.downloadMedia('https://example.com/video.mp4'),
        throwsA(isA<Exception>()),
      );
    });
  });
}
