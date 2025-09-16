import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const URLPaster());
}

class URLPaster extends StatelessWidget {
  const URLPaster({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Link Manager',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const HomeScreen(),
    );
  }
}
