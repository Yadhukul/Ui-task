import 'package:flutter/material.dart';
import 'package:myntra/Screens/Home.dart';
import 'package:myntra/Screens/bottombar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      color: Colors.white,
      home: Mybottom(),
    );
  }
}
