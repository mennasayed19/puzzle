import 'dart:math';

import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<int> tiles = List.generate(9, (index) => index + 1);
  int? firstSelected;
  final AudioPlayer _player = AudioPlayer();
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  void onTileTap(int index) async {
    if (firstSelected == null) {
      setState(() {
        firstSelected = index;
      });
    } else {
      setState(() {
        int temp = tiles[firstSelected!];
        tiles[firstSelected!] = tiles[index];
        tiles[index] = temp;
        firstSelected = null;
      });

      playSound('click-234708.mp3');
      if (isPuzzleSolved()) {
        playSound('solo-clap-90129.mp3');
      }
    }
  }

  bool isPuzzleSolved() {
    for (int i = 0; i < tiles.length; i++) {
      if (tiles[i] != i + 1) return false;
    }
    return true;
  }

  void shuffleNumbers() {
    tiles.shuffle(Random());
  }

  void playSound(String fileName) {
    _player.play(AssetSource('sounds/$fileName'));
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            IconButton(
              icon: const Icon(Icons.shuffle, size: 32, color: Colors.blue),
              onPressed: () {
                shuffleNumbers();
                playSound('click-234708.mp3');
                setState(() {});
              },
            ),
            const SizedBox(height: 20),
            const Text(
              'Tile Swap Puzzle',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 15),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(10),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemCount: tiles.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () => onTileTap(index),
                    child: Container(
                      decoration: BoxDecoration(
                        color: firstSelected == index
                            ? Colors.orange
                            : Colors.pinkAccent,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: Text(
                          '${tiles[index]}',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
