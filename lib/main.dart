import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp( MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({
    super.key,
  });

  @override
  State<MyApp> createState() => _MyAppState();
}
class _MyAppState extends State<MyApp> {
  int _currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        home: Scaffold(
           bottomNavigationBar:  BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(
              _currentIndex == 0 ? Icons.circle : Icons.circle_outlined
            ),
            label: 'Roll Dice 1',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              _currentIndex == 1 ? Icons.circle : Icons.circle_outlined
            ),
            label: 'Roll Dice 2',
          ),
        ],
      ),
          body: _currentIndex == 0 ? Sheesh() : Sheesh2()));
  }
}

class Sheesh extends StatefulWidget {
  const Sheesh({super.key});

  @override
  State<Sheesh> createState() => _SheeshState();
}

class _SheeshState extends State<Sheesh> {
  String imagePath = 'images/dice-1.png';
  int diceNum = 0;

  play() {
    setState(() {
      diceNum = Random().nextInt(6) + 1;
      imagePath = "images/dice-$diceNum.png";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(imagePath),
            ElevatedButton(onPressed: play, child: Text('play')),
          ],
        )
       
     ;
  }
}





class Sheesh2 extends StatefulWidget {
  const Sheesh2({super.key});

  @override
  State<Sheesh2> createState() => _Sheesh2State();
}

class _Sheesh2State extends State<Sheesh2> {
  String imagePath = 'images/dice-1.png';
  int diceNum = 0;

  play() {
    setState(() {
      diceNum = Random().nextInt(6) + 1;
      imagePath = "images/dice-$diceNum.png";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(imagePath),
            ElevatedButton(onPressed: play, child: Text('play')),
          ],
        )
       
     ;
  }
}

