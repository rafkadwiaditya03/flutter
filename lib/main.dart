import 'package:flutter/material.dart';
import 'screens/Home_screen.dart';

void main() {
  runApp(const StarCoffeeApp());
}

class StarCoffeeApp extends StatelessWidget {
  const StarCoffeeApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'StarCoffee',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFD6B284), // Warna dasar krem sesuai gambar
        primaryColor: const Color(0xFF8B5A16),
      ),
      home: const HomeScreen(),
    );
  }
}