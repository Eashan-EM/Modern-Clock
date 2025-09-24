import 'package:flutter/material.dart';
import 'package:modern_clock/clock.dart';
import 'dart:async';

void main() {
  Clock clock = Clock();
  runApp(const MyApp());
  clock.newTime(null);
  Timer.periodic(const Duration(minutes: 1), clock.newTime);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Modern Clock',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  Clock ?clock;

  @override
  void initState() {
    super.initState();
    clock = Clock();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Container(
      height: screenHeight,
      width: screenWidth,
      color: Colors.white,
      padding: EdgeInsets.all(20.0),
      child: Center(
        child: CustomPaint(
          painter: MyCirclePainter(),
          size: Size(300, 500), // Define the size of the canvas

        ),
      ),
    );
  }
}
