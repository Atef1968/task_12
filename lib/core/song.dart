import 'package:flutter/material.dart';

class Song {
  final String name;
  final String singer;
  final String imagePath;
  final String audioPath;
  final Duration? duration;
  final Color? nameTextColor;
  final Color? singerTextColor;

  Song({
    required this.name,
    required this.singer,
    required this.imagePath,
    required this.audioPath,
    this.duration,
    this.nameTextColor,
    this.singerTextColor,
  });

  static List<Song> playlist = [
    Song(
      name: "Dakiti",
      singer: "Bad Bunny",
      imagePath: "assets/images/bad_bunny.jpg",
      audioPath: "audio/dakiti.mp3",
      nameTextColor: Colors.white,
      singerTextColor: Colors.white,
    ),
    Song(
      name: "Dream it Possible",
      singer: "Delacey",
      imagePath: "assets/images/delacey.jpeg",
      audioPath: "audio/dream_it_possible.mp3",
      nameTextColor: Colors.white,
      singerTextColor: Colors.white,
    ),
    Song(
      name: "I Hope",
      singer: "Gabby Barrett",
      imagePath: "assets/images/gabby_barrett.jpeg",
      audioPath: "audio/i_hope.mp3",
      nameTextColor: Colors.black,
      singerTextColor: Colors.black,
    ),
    Song(
      name: "How You Like That",
      singer: "BLACKPINK",
      imagePath: "assets/images/blackpink.jpg",
      audioPath: "audio/how_you_like_that.mp3",
      nameTextColor: Colors.white,
      singerTextColor: Colors.white,
    ),
    Song(
      name: "Levitating",
      singer: "Dua Lipa",
      imagePath: "assets/images/dua_lipa.jpg",
      audioPath: "audio/levitating.mp3",
      nameTextColor: Colors.white,
      singerTextColor: Colors.white,
    ),
  ];
}
