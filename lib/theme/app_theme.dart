import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryBackground = Color(0xFF000000);
  static const Color colorScientificRow = Color.fromARGB(255, 99, 99, 252); 
  static const Color colorSpecialRow = Color.fromARGB(255, 170, 170, 255);    
  static const Color colorNumberBtn = Color.fromARGB(255, 32, 32, 32);     
  static const Color colorOperatorBtn = Color.fromARGB(255, 255, 140, 0);   
  static const Color colorDeleteBtn = Color.fromARGB(100, 255, 0, 30);     
  static const Color colorClearBtn = Color.fromARGB(255, 255, 13, 0);      
  static const Color colorEqualsBtn = Color.fromARGB(255, 255, 98, 0);     
  
  static const Color textPrimary = Colors.white;
  static const Color textDark = Color.fromARGB(255, 0, 0, 0);

  static ThemeData get themeData {
    return ThemeData(
      scaffoldBackgroundColor: primaryBackground,
      textTheme: const TextTheme(
        displayLarge: TextStyle(color: textPrimary, fontSize: 72, fontWeight: FontWeight.w400),
        headlineMedium: TextStyle(color: Colors.grey, fontSize: 32, fontWeight: FontWeight.w400),
      ),
    );
  }
}