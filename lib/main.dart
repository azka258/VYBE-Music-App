
import 'package:flutter/material.dart';

void main() {
  runApp(const VybeApp());
}

class VybeApp extends StatelessWidget {
  const VybeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'VYBE',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF101014),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFB7FF5B),
          surface: Color(0xFF1C1C22),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class Song {
  final String title;
  final String artist;
  final String image;
  final String duration;

  const Song({
    required this.title,
    required this.artist,
    required this.image,
    required this.duration,
  });
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController searchController = TextEditingController();

  bool isPlaying = false;
  int currentSong = 0;
  Set<int> favorites = {};

  final List<Song> songs = const [
    Song(
      title: 'Midnight City',
      artist: 'M83',
      image: 'https://images.unsplash.com/photo-1519608487953-e999c86e7455?w=500',
      duration: '4:03',
    ),
    Song(
      title: 'After Dark',
      artist: 'Mr.Kitty',
      image: 'https://images.unsplash.com/photo-1519681393784-d120267933ba?w=500',
      duration: '4:17',
    ),
    Song(
      title: 'Nightcall',
      artist: 'Kavinsky',
      image: 'https://images.unsplash.com/photo-1519608487953-e999c86e7455?w=500',
      duration: '4:18',
    ),
    Song(
      title: 'Space Song',
      artist: 'Beach House',
      image: 'https://images.unsplash.com/photo-1462331940025-496dfbfc7564?w=500',
      duration: '5:20',
    ),
  ];

  List<Song> get filteredSongs {
    return songs.where((song) {
      final query = searchController.text.toLowerCase();
      return song.title.toLowerCase().contains(query) ||
          song.artist.toLowerCase().contains(query);
    }).toList();
  }

  void playSong(int index) {
    setState(() {
      currentSong = index;
      isPlaying = true;
    });
  }

  void toggleFavorite(int index) {
    setState(() {
      if (favorites.contains(index)) {
        favorites.remove(index);
      } else {
        favorites.add(index);
      }
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final song = songs[currentSong];

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              const SizedBox(height: 22),
              Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'VYBE',
                          style: TextStyle(
                            color: Color(0xFFB7FF5B),
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 3,
                          ),
                        ),
                        Text(
                          'Music for your mood.',
                          style: TextStyle(color: Colors.white54),
                        ),
                      ],
                    ),
                  ),
                  const CircleAvatar(
                    backgroundColor: Color(0xFF292930),
                    child: Icon(Icons.person, color: Colors.white),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Search
              TextField(
                controller: searchController,
                onChanged: (value) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'Search songs or artists...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: const Color(0xFF1C1C22),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 22),

              // Featured playlist
              Stack(
                children: [
                  Container(
                    height: 170,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: const Color(0xFF292930),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Image.network(
                      'https://images.unsplash.com/photo-1470225620780-dba8ba36b745?w=900',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(color: const Color(0xFF35353D));
                      },
                    ),
                  ),
                  Container(
                    height: 170,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: const LinearGradient(
                        colors: [
                          Colors.black87,
                          Colors.transparent,
                        ],
                        begin: Alignment.bottomLeft,
                        end: Alignment.topRight,
                      ),
                    ),
                  ),
                  Positioned(
                    left: 18,
                    bottom: 18,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'FEATURED PLAYLIST',
                          style: TextStyle(
                            color: Color(0xFFB7FF5B),
                            fontSize: 11,
                            letterSpacing: 2,
                          ),
                        ),
                        const SizedBox(height: 5),
                        const Text(
                          'Late Night Vibes',
                          style: TextStyle(
                            fontSize: 23,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        ElevatedButton(
                          onPressed: () => playSong(0),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFB7FF5B),
                            foregroundColor: Colors.black,
                          ),
                          child: const Text('PLAY NOW'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 22),

              // Playlist heading
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Popular Songs',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    '${filteredSongs.length} songs',
                    style: const TextStyle(color: Colors.white54),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              // Song list
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.only(bottom: 10),
                  itemCount: filteredSongs.length,
                  itemBuilder: (context, index) {
                    final item = filteredSongs[index];
                    final originalIndex = songs.indexOf(item);
                    final isFavorite = favorites.contains(originalIndex);

                    return Card(
                      color: const Color(0xFF1C1C22),
                      margin: const EdgeInsets.only(bottom: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            item.image,
                            width: 52,
                            height: 52,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                width: 52,
                                height: 52,
                                color: Colors.grey.shade800,
                                child: const Icon(Icons.music_note),
                              );
                            },
                          ),
                        ),
                        title: Text(
                          item.title,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text(
                          item.artist,
                          style: const TextStyle(color: Colors.white54),
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              onPressed: () => toggleFavorite(originalIndex),
                              icon: Icon(
                                isFavorite
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                color: isFavorite
                                    ? const Color(0xFFB7FF5B)
                                    : Colors.white54,
                              ),
                            ),
                            Text(
                              item.duration,
                              style: const TextStyle(color: Colors.white54),
                            ),
                          ],
                        ),
                        onTap: () => playSong(originalIndex),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),

      // Mini player
      bottomNavigationBar: Container(
        color: const Color(0xFF1C1C22),
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      song.image,
                      width: 42,
                      height: 42,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 42,
                          height: 42,
                          color: Colors.grey.shade800,
                          child: const Icon(Icons.music_note),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(song.title, overflow: TextOverflow.ellipsis),
                        Text(
                          song.artist,
                          style: const TextStyle(
                            color: Colors.white54,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      setState(() {
                        isPlaying = !isPlaying;
                      });
                    },
                    icon: Icon(
                      isPlaying ? Icons.pause : Icons.play_arrow,
                      color: const Color(0xFFB7FF5B),
                      size: 30,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Icon(Icons.home, color: Color(0xFFB7FF5B)),
                  Icon(Icons.explore, color: Colors.white54),
                  Icon(Icons.favorite_border, color: Colors.white54),
                  Icon(Icons.library_music, color: Colors.white54),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
