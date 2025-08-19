import 'package:flutter/material.dart';
import 'package:rentalapp/pages/carvistedpage.dart';
import 'package:rentalapp/pages/homepage.dart';
import 'package:rentalapp/pages/startingpage.dart';


void main(){
  runApp(const MyWidget());
}

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Homepage(),
    
    );
  }
}