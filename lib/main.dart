import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(musicWidget());
}

class musicWidget extends StatelessWidget {
  const musicWidget({super.key});
  void playMusic(int musicNumber) {
    AudioPlayer player = AudioPlayer();
    player.play(AssetSource('music-$musicNumber.mp3'));
  }

  Expanded buildKey({
    required Color color,
    required int musicNumber,
    required String musicText,
  }) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 2.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.white),
          onPressed: () {
            playMusic(musicNumber);
          },
          child: Padding(
            padding: const EdgeInsets.only(left: 8.0, right: 8.0),
            child: Row(
              children: [
                Icon(Icons.music_note, color: color),
                SizedBox(width: 10),
                Text(musicText, style: TextStyle(color: color, fontSize: 20)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.purple,
        appBar: AppBar(
          title: const Text('Music Player'),
          backgroundColor: Colors.deepPurple,
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            buildKey(color: Colors.red, musicNumber: 1, musicText: 'Music One'),
            buildKey(
              color: Colors.orange,
              musicNumber: 2,
              musicText: 'Music Two',
            ),
            buildKey(
              color: Colors.yellow,
              musicNumber: 3,
              musicText: 'Music Three',
            ),
            buildKey(
              color: Colors.green,
              musicNumber: 4,
              musicText: 'Music Four',
            ),
            buildKey(
              color: Colors.blue,
              musicNumber: 5,
              musicText: 'Music Five',
            ),
            buildKey(
              color: Colors.indigo,
              musicNumber: 6,
              musicText: 'Music Six',
            ),
            buildKey(
              color: Colors.purple,
              musicNumber: 7,
              musicText: 'Music Seven',
            ),
          ],
        ),
      ),
    );
  }
}
