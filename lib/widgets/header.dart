import 'package:flutter/material.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return Container(
      width: double.infinity,
      color: const Color.fromARGB(255, 145, 63, 160),
      padding: EdgeInsets.only(top: topPadding),
      child: const Text(
        "Movies",
        textAlign: TextAlign.center,
        style: TextStyle(
          fontFamily: "DirtyLane",
          fontSize: 100,
          color: Colors.white,
        ),
      ),
    );
  }
}
