import 'playlist_node.dart';
import 'track.dart';

class Playlist<T> {
  PlaylistNode<T>? head;
  PlaylistNode<T>? tail;
  final String name;
  final List<Track> trackList = [];

  Playlist(this.name);

  void addSong(T track) {
    final newNode = PlaylistNode<T>(track);
    trackList.add(track as Track);

    if (head == null) {
      head = tail = newNode;
    } else {
      tail!.next = newNode;
      newNode.previous = tail;
      tail = newNode;
    }
  }

  void removeSong(T track) {
    PlaylistNode<T>? current = head;
    while (current != null && current.value != track) {
      current = current.next;
    }
    if (current == null) return;

    if (current.previous != null) {
      current.previous!.next = current.next;
    } else {
      head = current.next;
    }

    if (current.next != null) {
      current.next!.previous = current.previous;
    } else {
      tail = current.previous;
    }
    trackList.remove(track as Track);
  }

  void clear() {
    head = tail = null;
    trackList.clear();
  }

  // ← THESE 3 LINES FIX YOUR ERRORS
  bool get isEmpty => trackList.isEmpty;
  int get length => trackList.length;
  Track operator [](int index) => trackList[index];

  void printPlaylist() {
    print('Playlist "$name":');
    for (int i = 0; i < trackList.length; i++) {
      final track = trackList[i];
      print('${i + 1}. ${track.name} - ${track.artists}');
    }
  }
}