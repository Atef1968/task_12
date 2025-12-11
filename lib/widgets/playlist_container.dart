import 'package:flutter/material.dart';
import 'package:task_11/core/song.dart';
import 'playlist_row.dart';

class PlaylistContainer extends StatelessWidget {
  final double topStackHeight;
  final double overlap;
  final double bottomContainerHeight;

  final int selectedIndex;
  final int? playingIndex;
  final List<bool> favoriteList;

  final Function(int index) onRowTap;
  final Function(int index) onIconTap;

  const PlaylistContainer({
    super.key,
    required this.topStackHeight,
    required this.overlap,
    required this.bottomContainerHeight,
    required this.selectedIndex,
    required this.playingIndex,
    required this.favoriteList,
    required this.onRowTap,
    required this.onIconTap,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: topStackHeight - overlap,
      left: 0,
      right: 0,
      height: bottomContainerHeight,
      child: Container(
        decoration: const BoxDecoration(
          color: Color(0xFF0C091C),
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'PLAYLIST',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 8),

              /// Playlist list
              Expanded(
                child: ListView.builder(
                  itemCount: Song.playlist.length,
                  itemBuilder: (context, index) {
                    final song = Song.playlist[index];
                    bool isPlaying = playingIndex == index;

                    return PlaylistRow(
                      imagePath: song.imagePath,
                      title: song.name,
                      subtitle: song.singer,
                      isSelected: selectedIndex == index,

                      icon: Icon(isPlaying ? Icons.equalizer : Icons.favorite),

                      iconColor: isPlaying
                          ? (favoriteList[index] ? Colors.green : Colors.grey)
                          : (favoriteList[index] ? Colors.blue : Colors.grey),

                      onTap: () => onRowTap(index),
                      onIconTap: () => onIconTap(index),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
