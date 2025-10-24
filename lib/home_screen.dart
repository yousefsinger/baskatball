import 'package:baskatball/half_screen.dart';
import 'package:baskatball/item_button.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = 'home_screen';

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<HalfScreenState> teamAKey = GlobalKey<HalfScreenState>();
  final GlobalKey<HalfScreenState> teamBKey = GlobalKey<HalfScreenState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: Text('Points Counter'),
      ),
      body: Column(
        children: [
          SizedBox(
            height: 30,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              HalfScreen(key: teamAKey, teamName: 'Team A'),
              SizedBox(
                  height: 420,
                  child: VerticalDivider(
                    color: Colors.grey,
                    thickness: 1,
                  )),
              HalfScreen(key: teamBKey, teamName: 'Team B'),
            ],
          ),
          SizedBox(
            height: 50,
          ),
          ItemButton(
              text: 'Reset',
              onPressed: () {
                setState(() {
                  teamAKey.currentState?.score = 0;
                  teamBKey.currentState?.score = 0;
                });
              })
        ],
      ),
    );
  }
}
