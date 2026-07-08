import 'package:flutter/material.dart';
import 'game_screen.dart';
class MainPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            decoration: BoxDecoration(color: Colors.blueAccent),
            height: MediaQuery.of(context).size.height / 2,
            width: double.infinity,
            alignment: Alignment.center,
            child: MaterialButton(
              shape: CircleBorder(),
              height: 150,
              color: Colors.white,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: ((context) => GamePage())),
                );
              },
              child: Text("START"),
            ),
          ),
          Container(
            decoration: BoxDecoration(color: Colors.redAccent),
            height: MediaQuery.of(context).size.height / 2,
            width: double.infinity,
            alignment: Alignment.center,
            child: MaterialButton(
              shape: CircleBorder(),
              height: 150,
              color: Colors.white,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: ((context) => GamePage())),
                );
              },
              child: Text("START"),
            ),
          ),
        ],
      ),
    );
  }
}

