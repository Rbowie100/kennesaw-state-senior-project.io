import 'package:flutter/material.dart';
import '../api/spotify_api.dart';
import '../models/track.dart';
import '../models/playlist.dart';

class MusicProvider with ChangeNotifier {
  final SpotifyApi spotifyAPI;
  List<Track> _tracks = [];
  bool _isLoading = false;
  Playlist<Track> _currentPlaylist = Playlist<Track>('Current Playlist');

  MusicProvider(this.spotifyAPI);

  List<Track> get tracks => _tracks;
  bool get isLoading => _isLoading;
  Playlist<Track> get currentPlaylist => _currentPlaylist;

  Future<void> searchTrack(String keyword) async {
    _isLoading = true;
    notifyListeners();

    try {
      _tracks = await spotifyAPI.searchTrack(keyword);
    } catch (e) {
      print('Error searching tracks: $e');
    }
    _isLoading = false;
    notifyListeners();
  }

  void addToPlaylist(Track track) {
    _currentPlaylist.addSong(track);
    notifyListeners();
    print('Added "${track.name}" to playlist. Total songs: ${_currentPlaylist.length}');
  }

  void removeFromPlaylist(Track track) {
    _currentPlaylist.removeSong(track);
    notifyListeners();
    print('Removed "${track.name}" from playlist. Total songs: ${_currentPlaylist.length}');
  }

  void printCurrentPlaylist() {
    print('Playlist "${_currentPlaylist.name}":');
    _currentPlaylist.printPlaylist();
  }

  void clearPlaylist() {
    _currentPlaylist.clear();
    notifyListeners();
  }
}