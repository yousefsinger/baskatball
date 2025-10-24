import 'package:baskatball/home_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(Basketball());
}

class Basketball extends StatelessWidget {
  const Basketball({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}
