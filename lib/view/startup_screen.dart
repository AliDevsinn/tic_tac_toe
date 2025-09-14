import 'package:flutter/material.dart';
import 'package:tic_tac_toe/view/gamepage.dart';

import '../../constants/Constants.dart';

class StartupScreen extends StatefulWidget {
  const StartupScreen({super.key});

  @override
  State<StartupScreen> createState() => _StartupScreenState();
}

class _StartupScreenState extends State<StartupScreen> {
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      floatingActionButtonAnimator: FloatingActionButtonAnimator.scaling,
      floatingActionButton: Center(
        child: FloatingActionButton.extended(
          clipBehavior: Clip.hardEdge,
          materialTapTargetSize: MaterialTapTargetSize.padded,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          backgroundColor: Constants.purpleColor,
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) {
                  return Gamepage();
                },
              ),
            );
            setState(() {});
          },
          icon: const Icon(Icons.play_arrow, color: Constants.whiteColor),
          label: const Text(
            "Start Game",
            style: TextStyle(
              color: Constants.whiteColor,
              fontWeight: FontWeight.w900,
              fontSize: 20,
              letterSpacing: 1,
            ),
          ),
          focusColor: Constants.blueColor,
          hoverColor: Constants.blueColor,
          splashColor: Constants.blueColor,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Constants.purpleColor,
        surfaceTintColor: Constants.purpleColor,
        title: const Text(
          "Tic Tac Toe",
          style: TextStyle(
            color: Constants.whiteColor,
            fontWeight: FontWeight.w900,
            fontSize: 30,
            letterSpacing: 1,
          ),
        ),
      ),
      body: Container(
        height: size.height,
        width: size.width,
        child: Image.asset("assets/OIP.webp", fit: BoxFit.cover),
      ),
    );
  }
}
