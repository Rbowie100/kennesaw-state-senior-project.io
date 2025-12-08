// lib/widgets/featured_page.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/spotify_player.dart';
import '../providers/music_provider.dart';

class FeaturedPage extends StatelessWidget {
  const FeaturedPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MusicProvider>();

    // Pick a random track from last search results
    final randomTrack = provider.tracks.isNotEmpty
        ? provider.tracks[DateTime.now().millisecondsSinceEpoch % provider.tracks.length]
        : null;

    if (randomTrack == null) {
      return const Center(
        child: Text('Search for songs first to discover featured tracks!'),
      );
    }

    return Center(
      child: Card(
        elevation: 10,
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Featured Discovery', style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 20),
              Image.network(
                randomTrack.imgURL,
                height: 250,
                width: 250,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const Icon(Icons.music_note, size: 120),
              ),
              const SizedBox(height: 20),
              Text(randomTrack.name, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              Text(randomTrack.artists, style: const TextStyle(fontSize: 20)),
              const SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: () => SpotifyPlayer.playTrack(randomTrack),
                icon: const Icon(Icons.play_circle_fill, size: 50),
                label: const Text('Play Full Song', style: TextStyle(fontSize: 24)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}