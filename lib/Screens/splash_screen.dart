import 'dart:async';

import 'package:flutter/material.dart';
import 'package:full_impact_app/Screens/onboarding_screen.dart';
import 'package:full_impact_app/utils/app_images.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    Timer(
      const Duration(seconds: 3),
      () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const OnboardingScreen(),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// Background
          Positioned.fill(
            child: Image.asset(
              AppImages.background,
              fit: BoxFit.cover,
            ),
          ),

          /// Dark Overlay
          Positioned.fill(
            child: Container(
              color: const Color(0xFF020B1D).withOpacity(0.25),
            ),
          ),

          /// Logo
          Center(
            child: Image.asset(
              AppImages.logo,
              width: 180,
            ),
          ),
        ],
      ),
    );
  }
}