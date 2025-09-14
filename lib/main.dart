import 'package:flutter/material.dart';
import 'package:tic_tac_toe/view/gamepage.dart';
import 'package:tic_tac_toe/view/startup_screen.dart';

void main(List<String> args) {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: StartupScreen(),
      // home: Gamepage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
