import 'package:flutter/material.dart';
import 'package:music_app_final/widgets/featured_page.dart';
import 'package:provider/provider.dart';
import 'api/spotify_api.dart';
import 'providers/music_provider.dart';
import 'search.dart';
import 'services/spotify_player.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ChangeNotifierProvider(
      create: (_) => MusicProvider(SpotifyApi()),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Music App - Senior Project',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.green)),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Spotify 2.0'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        // REMOVED LOGIN BUTTON — NOT NEEDED FOR FULL SONGS
      ),
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: selectedIndex,
            onDestinationSelected: (v) => setState(() => selectedIndex = v),
            destinations: const [
              NavigationRailDestination(icon: Icon(Icons.search), label: Text('Search')),
              NavigationRailDestination(icon: Icon(Icons.star), label: Text('Featured')),
              NavigationRailDestination(icon: Icon(Icons.playlist_play), label: Text('Playlist')),
            ],
          ),
          Expanded(
            child: selectedIndex == 0
                ? const GeneratorPage()
                : selectedIndex == 1
                ? const FeaturedPage()
                : const FavoritesPage(),
          ),
        ],
      ),
    );
  }
}


class GeneratorPage extends StatelessWidget {
  const GeneratorPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SearchBox(),
        const SizedBox(height: 20),
        Expanded(
          child: Consumer<MusicProvider>(
            builder: (context, provider, _) {
              if (provider.isLoading) return const Center(child: CircularProgressIndicator());
              if (provider.tracks.isEmpty) return const Center(child: Text('Search for a song'));
              return ListView.builder(
                itemCount: provider.tracks.length,
                itemBuilder: (context, i) {
                  final track = provider.tracks[i];
                  return ListTile(
                    leading: Image.network(track.imgURL, width: 50, height: 50,
                        errorBuilder: (_, __, ___) => const Icon(Icons.music_note)),
                    title: Text(track.name),
                    subtitle: Text(track.artists),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.add_circle, color: Colors.green),
                          onPressed: () => provider.addToPlaylist(track),
                        ),
                        IconButton(
                          icon: const Icon(Icons.play_circle_fill, color: Colors.green),
                          onPressed: () => SpotifyPlayer.playTrack(track),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});
  @override
  Widget build(BuildContext context) {
    final playlist = context.watch<MusicProvider>().currentPlaylist;
    if (playlist.isEmpty) return const Center(child: Text('Your playlist is empty'));
    return ListView.builder(
      itemCount: playlist.length,
      itemBuilder: (context, index) {
        final track = playlist[index];
        return ListTile(
          leading: Image.network(track.imgURL, width: 50, height: 50,
              errorBuilder: (_, __, ___) => const Icon(Icons.music_note)),
          title: Text(track.name),
          subtitle: Text(track.artists),
          trailing: IconButton(
            icon: const Icon(Icons.play_circle_fill, color: Colors.green),
            onPressed: () => SpotifyPlayer.playTrack(track),
          ),
        );
      },
    );
  }
}