import 'dart:io';
import '../models/track.dart';

class SpotifyPlayer {
  static Future<void> playTrack(Track track) async {
    try {
      final url = 'spotify:track:${track.uri.split(':').last}';
      if (Platform.isAndroid) {
        await Process.run('am', ['start', '-a', 'android.intent.action.VIEW', '-d', url]);
      } else if (Platform.isWindows) {
        await Process.run('cmd', ['/c', 'start', '', url]);
      }
      print('Now playing: ${track.name}');
    } catch (e) {
      print('Spotify app not installed');
    }
  }
}