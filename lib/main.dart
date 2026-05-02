import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/calculator_screen.dart';

void main() => runApp(const ScientificCalcApp());

class ScientificCalcApp extends StatelessWidget {
  const ScientificCalcApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.themeData,
      home: const CalculatorScreen(),
    );
  }
}