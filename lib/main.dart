import 'package:calculator_app/WaterTrackerApp/WaterTracker.dart';
import 'package:calculator_app/app.dart';
import 'package:flutter/material.dart';

import 'calculator_app.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //home:  CalculatorApp(),
      home: Home(),
    );
  }
}


