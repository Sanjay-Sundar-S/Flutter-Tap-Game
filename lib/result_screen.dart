import 'package:flutter/material.dart';
import 'main_screen.dart';

class ResultPage extends StatelessWidget {
  int score = 0;
  String player = "";
  ResultPage(this.score, this.player);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: player == "A" ? Colors.blueAccent : Colors.redAccent,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              score.toString(),
              style: TextStyle(fontSize: 60, fontWeight: FontWeight.bold),
            ),
            Text("Player $player Won 🎉", style: TextStyle(fontSize: 35)),
            MaterialButton(
              color: Colors.white,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: ((context) => MainPage())),
                );
              },
              child: Text("Restart Game"),
            ),
          ],
        ),
      ),
    );
  }
}
