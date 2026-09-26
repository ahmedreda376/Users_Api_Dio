import 'package:flutter/material.dart';
import 'package:flutter_application_1/Screens/home_screen.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:  HomeScreen(),
      debugShowCheckedModeBanner: false,
      title: 'Users App',
    );
  }
}