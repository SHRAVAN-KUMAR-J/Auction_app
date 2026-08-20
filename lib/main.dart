import 'package:flutter/material.dart';
import 'screens/main_screen.dart';

void main() {
  runApp(const CrickHuntApp());
}

class CrickHuntApp extends StatelessWidget {
  const CrickHuntApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Crick Hunt - Cricket Auction',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: const Color(0xFF1967D2),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1967D2),
          primary: const Color(0xFF1967D2),
        ),
        scaffoldBackgroundColor: const Color(0xFFF6F8FB),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1967D2),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        fontFamily: 'Roboto',
      ),
      home: const MainScreen(),
    );
  }
}
