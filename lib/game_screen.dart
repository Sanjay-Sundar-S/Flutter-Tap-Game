import 'package:flutter/material.dart';
import 'result_screen.dart';

class GamePage extends StatefulWidget {
  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  double bluecardHeight = 0;
  double redcardHeight = 0;
  bool intialized = false;
  int playerAscore = 0;
  int playerBscore = 0;
  @override
  Widget build(BuildContext context) {
    if (intialized == false) {
      bluecardHeight = MediaQuery.of(context).size.height / 2;
      redcardHeight = MediaQuery.of(context).size.height / 2;
      intialized = true;
    }

    return Scaffold(
      body: Column(
        children: [
          MaterialButton(
            onPressed: () {
              setState(() {
                bluecardHeight = bluecardHeight + 30;
                redcardHeight = redcardHeight - 30;
                playerAscore = playerAscore + 5;
              });
              double winingHeight = MediaQuery.of(context).size.height - 60;
              if (bluecardHeight > winingHeight) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: ((context) => ResultPage(playerAscore, "A")),
                  ),
                );
              }
            },
            padding: EdgeInsets.zero,
            child: Container(
              color: Colors.blueAccent,
              height: bluecardHeight,
              width: double.infinity,
              padding: EdgeInsets.fromLTRB(30, 0, 0, 0),
              alignment: Alignment.topLeft,
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      "Player A",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    playerAscore.toString(),
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
          MaterialButton(
            onPressed: () {
              setState(() {
                redcardHeight = redcardHeight + 30;
                bluecardHeight = bluecardHeight - 30;
                playerBscore = playerBscore + 5;
              });
              double winingHeight = MediaQuery.of(context).size.height - 60;
              if (redcardHeight > winingHeight) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: ((context) => ResultPage(playerBscore, "B")),
                  ),
                );
              }
            },
            padding: EdgeInsets.zero,
            child: Container(
              color: Colors.redAccent,
              height: redcardHeight,
              width: double.infinity,
              alignment: Alignment.bottomLeft,
              padding: EdgeInsets.fromLTRB(30, 0, 0, 0),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      "Player B",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    playerBscore.toString(),
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}