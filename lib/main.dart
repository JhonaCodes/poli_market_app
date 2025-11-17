import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const PoliMarketApp());
}

class PoliMarketApp extends StatelessWidget {
  const PoliMarketApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PoliMarket',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
