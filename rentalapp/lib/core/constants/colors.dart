import 'package:flutter/material.dart';

class Appcolors{
LinearGradient myGradient = LinearGradient(
   colors: [
      Color.fromARGB(255, 255, 255, 255), // Dark Blue/Black
      Color(0xFF203A43), // Deep Blue
      Color(0xFF2C5364), // Teal Blue
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

LinearGradient myGradient2 = LinearGradient(
  colors: [
    Color.fromARGB(255, 255, 255, 255), // Blue
    Color.fromARGB(255, 255, 255, 255), // Purple
  ],
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
);
final fontcolouru = const Color.fromARGB(255, 255, 255, 255);
}