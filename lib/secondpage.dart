import 'dart:math';

import 'package:flutter/material.dart';

class RandomNumberGenerator extends StatefulWidget {
  const RandomNumberGenerator({super.key});

  @override
  State<RandomNumberGenerator> createState() => _RandomNumberGeneratorState();
}

class _RandomNumberGeneratorState extends State<RandomNumberGenerator> {

  final Random _rand = Random();
  int _randomNum = 0;

  void genRandomNum() {
    setState(() {
      _randomNum = _rand.nextInt(20);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurpleAccent,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              'Random Number',
              style: TextStyle(
                fontSize: 25,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),

            Text(
              '$_randomNum',
              style: TextStyle(
                fontSize: 80,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
              ),
              onPressed: () => genRandomNum(), 
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Text(
                  'Generate Random Number',
                  style: TextStyle(fontSize: 20,),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

