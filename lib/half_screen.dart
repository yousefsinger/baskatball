import 'package:flutter/material.dart';

import 'item_button.dart';

class HalfScreen extends StatefulWidget {
  late String teamName;

  HalfScreen({super.key, required this.teamName});

  @override
  State<HalfScreen> createState() => HalfScreenState();
}

class HalfScreenState extends State<HalfScreen> {
  int score = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          widget.teamName,
          style: TextStyle(fontSize: 30),
        ),
        Text(
          '$score',
          style: TextStyle(fontSize: 120),
        ),
        ItemButton(
            text: 'Add 1 Point',
            onPressed: () {
              setState(() {
                score += 1;
              });
            }),
        ItemButton(
            text: 'Add 2 Point',
            onPressed: () {
              setState(() {
                score += 2;
              });
            }),
        ItemButton(
            text: 'Add 3 Point',
            onPressed: () {
              setState(() {
                score += 3;
              });
            }),
      ],
    );
  }
}
