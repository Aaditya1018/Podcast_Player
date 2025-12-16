import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Import your necessary files
import '../models/song.dart';
import '../services/song_service.dart';
import '../components/my_drawer.dart';
import '../models/playlist_provider.dart';
import 'song_page.dart'; // Assuming you navigate here

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // late final dynamic playlistProvider; // <-- Remove or fix this line if you're using Provider.of in initState

  // @override
  // void initState() {
  //   super.initState();
  //   // get the playlist provider
  //   // playlistProvider = Provider.of<PlaylistProvider>(context, listen: false);
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('P O D C A S T'),
      ),
      drawer: const MyDrawer(),

      // START: Corrected body
      body: Consumer<PlaylistProvider>(
        builder: (context, value, child) {

          // Use a StreamBuilder to fetch and listen to the song list
          return StreamBuilder<List<Song>>( // <--- Type is correctly List<Song>
            stream: SongService().getSongs(), // <--- Stream returns List<Song>

            builder: (context, snapshot) {

              // 1. Loading State
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              // 2. Error State
              if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              }

              // 3. No Data State
              if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return const Center(child: Text('No songs found'));
              }

              // 4. Data Available State
              final songs = snapshot.data!; // Data is already List<Song>

              // Build the ListView to display the songs
              return ListView.builder(
                itemCount: songs.length,
                itemBuilder: (context, index) {
                  final song = songs[index];

                  return ListTile(
                      leading: (song.albumArtImagePath != null && song.albumArtImagePath.isNotEmpty)
                          ? Image.network(song.albumArtImagePath, width: 50) // <-- USE albumArtImagePath
                          : const Icon(Icons.music_note, size: 50),

                    title: Text(song.songName),
                    subtitle: Text(song.artistName),

                    onTap: () {
                      // Navigate to song page and play the song
                      value.currentSongIndex = index;
                      // Navigate to the SongPage
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SongPage(),
                        ),
                      );
                    },
                  ); // </ListTile>
                },
              ); // </ListView.builder>
            }, // </StreamBuilder builder function>
          ); // </StreamBuilder widget>
        }, // </Consumer builder function>
      ), // </Consumer widget>
    ); // </Scaffold widget>
  } // </Widget build(BuildContext context)>
} // </_HomePageState class>