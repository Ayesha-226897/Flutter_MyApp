import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  final Widget BottomNavigationBar;

  const SettingsScreen({super.key, required this.BottomNavigationBar});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: const Text("Settings Screen"),
      
      bottomNavigationBar: BottomNavigationBar,
    );
  }
}