import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 32, 32, 32),
      body: Container(
        width: 500,
        color: const Color.fromARGB(255, 145, 63, 160),
        child: Text(
          "Movies",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: "DirtyLane",
            fontSize: 100,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
