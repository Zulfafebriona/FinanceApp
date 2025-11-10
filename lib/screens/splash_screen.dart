import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
    _controller.forward();

    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background gradasi
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF1565C0), 
                  Color(0xFF64B5F6), 
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          // Logo & teks animasi
          Center(
            child: FadeTransition(
              opacity: _fade,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.account_balance_wallet_rounded,
                    size: 100,
                    color: Colors.white,
                  )
                      .animate()
                      .scale(begin: const Offset(0.8, 0.8), end: const Offset(1.1, 1.1), duration: 1200.ms)
                      .then(delay: 500.ms)
                      .scale(end: const Offset(1.0, 1.0), duration: 500.ms)
                      .shake(duration: const Duration(milliseconds: 600), hz: 3.0, offset: const Offset(0, 2)),

                  const SizedBox(height: 24),

                  Animate(
                    effects: [
                      FadeEffect(duration: 800.ms),
                      ShimmerEffect(duration: 1200.ms),
                    ],
                    child: const Text(
                      'Finance Mate',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  Animate(
                    effects: [
                      FadeEffect(duration: 800.ms, delay: 600.ms),
                      SlideEffect(begin: const Offset(0, 0.3), duration: 800.ms),
                    ],
                    child: const Text(
                      'Kelola keuanganmu dengan mudah 💰',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
