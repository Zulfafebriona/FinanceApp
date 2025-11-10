import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const FinanceMateApp());
}

class FinanceMateApp extends StatelessWidget {
  const FinanceMateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Finance Mate',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF1565C0), // biru utama
        scaffoldBackgroundColor: const Color(0xFFE3F2FD), // biru muda lembut
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1565C0), // biru tua
          foregroundColor: Colors.white,
          elevation: 2,
        ),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}
