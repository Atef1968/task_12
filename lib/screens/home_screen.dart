import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:task_11/core/song.dart';
import 'package:task_11/screens/playing_screen.dart';
import 'package:task_11/widgets/playlist_container.dart';
import 'package:task_11/widgets/upper_row.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;
  late AudioPlayer playSong; // AudioPlayer instance
  bool isPlaying = false; // Tracks play/pause state

  int? playingIndex;
  bool isFavorite = true;
  List<bool> favoriteList = [true, true, true, true, true];

  Future<void> playAudio(String audioPath) async {
    await playSong.play(AssetSource(audioPath));
  }

  Future<void> pauseAudio() async {
    await playSong.pause();
  }

  Future<void> resumeAudio() async {
    await playSong.resume();
  }

  Future<void> stopAudio() async {
    await playSong.stop();
  }

  @override
  void initState() {
    super.initState();
    playSong = AudioPlayer();

    // Listen to state changes and update isPlaying
    playSong.onPlayerStateChanged.listen((state) {
      setState(() {
        isPlaying = (state == PlayerState.playing);
      });
    });
  }

  @override
  void dispose() {
    playSong.dispose();
    super.dispose();
  }

  void toggleAudio() async {
    if (isPlaying) {
      await pauseAudio();
    } else {
      await playAudio(Song.playlist[selectedIndex].audioPath);
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    const topStackHeight = 260.0;
    const overlap = 15.0;
    final bottomContainerHeight = screenHeight - (topStackHeight - overlap);
    final currentSong = Song.playlist[selectedIndex];
    bool isTopFavorite = favoriteList[selectedIndex];

    return SafeArea(
      child: Scaffold(
        body: Stack(
          clipBehavior: Clip.none,
          children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 400),
              child: Image.asset(
                currentSong.imagePath,
                key: ValueKey(currentSong.imagePath),
                fit: BoxFit.cover,
                height: 250,
                width: double.infinity,
              ),
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.3),
                    Colors.black.withValues(alpha: 0.7),
                  ],
                ),
              ),
            ),

            /// Bottom container
            PlaylistContainer(
              topStackHeight: topStackHeight,
              overlap: overlap,
              bottomContainerHeight: bottomContainerHeight,
              selectedIndex: selectedIndex,
              playingIndex: playingIndex,
              favoriteList: favoriteList,
              onRowTap: (index) {
                setState(() {
                  selectedIndex = index;
                  playingIndex = index;
                  playAudio(Song.playlist[index].audioPath);
                });
              },
              onIconTap: (index) {
                setState(() {
                  favoriteList[index] = !favoriteList[index];
                });
              },
            ),

            Positioned(
              top: 0,
              left: 0,
              child: SizedBox(
                width: MediaQuery.of(context).size.width,
                child: UpperRow(
                  onLeftTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => PlayingScreen()),
                    );
                  },
                  rightIcon: Icon(
                    Icons.favorite,
                    color: isTopFavorite ? Colors.blue : Colors.white,
                    size: 26,
                  ),
                ),
              ),
            ),

            // ✅ Play/Pause Button
            Positioned(
              top: 220,
              right: 15,
              child: InkWell(
                child: CircleAvatar(
                  radius: 25,
                  backgroundColor: Colors.blue,
                  child: Icon(
                    isPlaying ? Icons.pause : Icons.play_arrow,
                    color: Colors.white,
                  ),
                ),
                onTap: () {
                  toggleAudio();
                },
              ),
            ),

            Positioned(
              top: 180,
              left: 10,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    Song.playlist[selectedIndex].name,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Song.playlist[selectedIndex].nameTextColor,
                    ),
                  ),
                  Text(
                    Song.playlist[selectedIndex].singer,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Song.playlist[selectedIndex].singerTextColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
