import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const PocketKharchApp());
}

class PocketKharchApp extends StatelessWidget {
  const PocketKharchApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pocket Kharch',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
