// ignore_for_file: unnecessary_string_interpolations

import 'package:flutter/material.dart';
import 'package:tic_tac_toe/constants/Constants.dart';

class Gamepage extends StatefulWidget {
  Gamepage({super.key});

  @override
  State<Gamepage> createState() => _GamepageState();
}

class _GamepageState extends State<Gamepage> {
  void checktick() {
    if (c1 == tick && c2 == tick && c3 == tick ||
        c4 == tick && c5 == tick && c6 == tick ||
        c7 == tick && c8 == tick && c9 == tick ||
        c1 == tick && c4 == tick && c7 == tick ||
        c2 == tick && c5 == tick && c8 == tick ||
        c3 == tick && c6 == tick && c9 == tick ||
        c1 == tick && c5 == tick && c9 == tick ||
        c3 == tick && c5 == tick && c7 == tick ||
        c4 == tick && c5 == tick && c6 == tick) {
      showalerttick();
    }
    ;
  }

  void checktac() {
    if (c1 == tac && c2 == tac && c3 == tac ||
        c4 == tac && c5 == tac && c6 == tac ||
        c7 == tac && c8 == tac && c9 == tac ||
        c1 == tac && c4 == tac && c7 == tac ||
        c2 == tac && c5 == tac && c8 == tac ||
        c3 == tac && c6 == tac && c9 == tac ||
        c1 == tac && c5 == tac && c9 == tac ||
        c3 == tac && c5 == tac && c7 == tac ||
        c4 == tac && c5 == tac && c6 == tac) {
      showalert();
    }
    ;
  }

  void ischeckfill() {
    if (c1 != '' &&
        c2 != '' &&
        c3 != '' &&
        c4 != '' &&
        c5 != '' &&
        c6 != '' &&
        c7 != '' &&
        c8 != '' &&
        c9 != '')
      ;
    {
      checkDraw();
    }
  }

  void checkDraw() {
    bool tickWins =
        (c1 == tick && c2 == tick && c3 == tick) ||
        (c4 == tick && c5 == tick && c6 == tick) ||
        (c7 == tick && c8 == tick && c9 == tick) ||
        (c1 == tick && c4 == tick && c7 == tick) ||
        (c2 == tick && c5 == tick && c8 == tick) ||
        (c3 == tick && c6 == tick && c9 == tick) ||
        (c1 == tick && c5 == tick && c9 == tick) ||
        (c3 == tick && c5 == tick && c7 == tick);

    bool tacWins =
        (c1 == tac && c2 == tac && c3 == tac) ||
        (c4 == tac && c5 == tac && c6 == tac) ||
        (c7 == tac && c8 == tac && c9 == tac) ||
        (c1 == tac && c4 == tac && c7 == tac) ||
        (c2 == tac && c5 == tac && c8 == tac) ||
        (c3 == tac && c6 == tac && c9 == tac) ||
        (c1 == tac && c5 == tac && c9 == tac) ||
        (c3 == tac && c5 == tac && c7 == tac);

    if (!tickWins &&
        !tacWins &&
        c1 != null &&
        c2 != null &&
        c3 != null &&
        c4 != null &&
        c5 != null &&
        c6 != null &&
        c7 != null &&
        c8 != null &&
        c9 != null) {
      showalertdraw();
    }
  }

  void showalert() {
    showDialog(
      context: context, // use the context from the State
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Win'),
          content: Text('Player 2 win.'),
          actions: <Widget>[
            TextButton(
              child: Text('OK'),
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
            ),
          ],
        );
      },
    );
  }

  void showalerttick() {
    showDialog(
      context: context, // use the context from the State
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Win'),
          content: Text('Player 1 win.'),
          actions: <Widget>[
            TextButton(
              child: Text('OK'),
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
            ),
          ],
        );
      },
    );
  }

  void showalertdraw() {
    showDialog(
      context: context, // use the context from the State
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Draw'),
          content: Text('This is a draw.'),
          actions: <Widget>[
            TextButton(
              child: Text('OK'),
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
            ),
          ],
        );
      },
    );
  }

  void togglePlayer() {
    setState(() {
      if (name == "1") {
        name = "2";
      } else {
        name = "1";
      }
    });
  }

  void change1() {
    (name == "1") ? c1 = tick : c1 = tac;
  }

  void change2() {
    (name == "2") ? c2 = tac : c2 = tick;
  }

  void change3() {
    (name == "1") ? c3 = tick : c3 = tac;
  }

  void change4() {
    (name == "2") ? c4 = tac : c4 = tick;
  }

  void change5() {
    (name == "1") ? c5 = tick : c5 = tac;
  }

  void change6() {
    (name == "2") ? c6 = tac : c6 = tick;
  }

  void change7() {
    (name == "1") ? c7 = tick : c7 = tac;
  }

  void change8() {
    (name == "2") ? c8 = tac : c8 = tick;
  }

  void change9() {
    (name == "1") ? c9 = tick : c9 = tac;
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        height: size.height,
        width: size.width,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Constants.blueColor,
              Constants.whiteColor,
              Constants.purpleColor,
            ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Player : ",
                      style: TextStyle(
                        color: Constants.blueColor,
                        fontSize: 30,
                      ),
                    ),
                    SizedBox(width: 10),
                    Text(
                      "$name",
                      style: TextStyle(
                        color: Constants.blueColor,
                        fontSize: 30,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 60),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  InkWell(
                    onTap: () {
                      change1();
                      togglePlayer();
                      ischeckfill();
                      checktick();
                      checktac();

                      setState(() {});
                    },
                    child: Container(
                      height: 100,
                      width: 100,
                      decoration: BoxDecoration(
                        color: Constants.whiteColor,
                        border: Border.all(
                          color: Constants.blueColor,
                          width: 2,
                        ),
                      ),
                      child: Center(child: c1),
                    ),
                  ),
                  SizedBox(width: 3),
                  InkWell(
                    onTap: () {
                      change2();
                      togglePlayer();
                      ischeckfill();
                      checktick();
                      checktac();

                      setState(() {});
                    },
                    child: Container(
                      height: 100,
                      width: 100,
                      decoration: BoxDecoration(
                        color: Constants.whiteColor,
                        border: Border.all(
                          color: Constants.blueColor,
                          width: 2,
                        ),
                      ),
                      child: Center(child: c2),
                    ),
                  ),

                  SizedBox(width: 3),
                  InkWell(
                    onTap: () {
                      change3();
                      togglePlayer();
                      ischeckfill();
                      checktick();
                      checktac();

                      setState(() {});
                    },
                    child: Container(
                      height: 100,
                      width: 100,
                      decoration: BoxDecoration(
                        color: Constants.whiteColor,
                        border: Border.all(
                          color: Constants.blueColor,
                          width: 2,
                        ),
                      ),
                      child: Center(child: c3),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 3),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  InkWell(
                    onTap: () {
                      change4();
                      togglePlayer();
                      ischeckfill();
                      checktick();
                      checktac();

                      setState(() {});
                    },
                    child: Container(
                      height: 100,
                      width: 100,
                      decoration: BoxDecoration(
                        color: Constants.whiteColor,
                        border: Border.all(
                          color: Constants.blueColor,
                          width: 2,
                        ),
                      ),
                      child: Center(child: c4),
                    ),
                  ),
                  SizedBox(width: 3),
                  InkWell(
                    onTap: () {
                      change5();
                      togglePlayer();
                      ischeckfill();
                      checktick();
                      checktac();

                      setState(() {});
                    },
                    child: Container(
                      height: 100,
                      width: 100,
                      decoration: BoxDecoration(
                        color: Constants.whiteColor,
                        border: Border.all(
                          color: Constants.blueColor,
                          width: 2,
                        ),
                      ),
                      child: Center(child: c5),
                    ),
                  ),
                  SizedBox(width: 3),
                  InkWell(
                    onTap: () {
                      change6();
                      togglePlayer();
                      ischeckfill();
                      checktick();
                      checktac();

                      setState(() {});
                    },
                    child: Container(
                      height: 100,
                      width: 100,
                      decoration: BoxDecoration(
                        color: Constants.whiteColor,
                        border: Border.all(
                          color: Constants.blueColor,
                          width: 2,
                        ),
                      ),
                      child: Center(child: c6),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 3),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  InkWell(
                    onTap: () {
                      change7();
                      togglePlayer();
                      ischeckfill();
                      checktick();
                      checktac();

                      setState(() {});
                    },
                    child: Container(
                      height: 100,
                      width: 100,
                      decoration: BoxDecoration(
                        color: Constants.whiteColor,
                        border: Border.all(
                          color: Constants.blueColor,
                          width: 2,
                        ),
                      ),
                      child: Center(child: c7),
                    ),
                  ),
                  SizedBox(width: 3),
                  InkWell(
                    onTap: () {
                      change8();
                      togglePlayer();
                      ischeckfill();
                      checktick();
                      checktac();

                      setState(() {});
                    },
                    child: Container(
                      height: 100,
                      width: 100,
                      decoration: BoxDecoration(
                        color: Constants.whiteColor,
                        border: Border.all(
                          color: Constants.blueColor,
                          width: 2,
                        ),
                      ),
                      child: Center(child: c8),
                    ),
                  ),
                  SizedBox(width: 3),
                  InkWell(
                    onTap: () {
                      change9();
                      togglePlayer();
                      ischeckfill();
                      checktick();
                      checktac();

                      setState(() {});
                    },
                    child: Container(
                      height: 100,
                      width: 100,
                      decoration: BoxDecoration(
                        color: Constants.whiteColor,
                        border: Border.all(
                          color: Constants.blueColor,
                          width: 2,
                        ),
                      ),
                      child: Center(child: c9),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.transparent,
        leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(Icons.arrow_back, color: Constants.blueColor, size: 30),
        ),
      ),
    );
  }

  var tick = Icon(Icons.check, color: Constants.blueColor, size: 50);

  var tac = Icon(Icons.close, color: Constants.purpleColor, size: 50);

  var c1, c2, c3, c4, c5, c6, c7, c8, c9;
  var name = "1";
}
