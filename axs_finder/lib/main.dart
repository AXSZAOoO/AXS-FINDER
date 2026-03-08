import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(DondeLoDejeApp());
}

class DondeLoDejeApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '¿Dónde lo dejé?',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomeScreen(),
    );
  }
}
