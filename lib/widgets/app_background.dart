import 'package:flutter/material.dart';
import '../utils/app_images.dart';

class AppBackground extends StatelessWidget {
  final Widget child;

  const AppBackground({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Image.asset(
            AppImages.background,
            fit: BoxFit.cover,
          ),
        ),

        Positioned.fill(
          child: Container(
            color: const Color(0xFF010B1F).withOpacity(.15),
          ),
        ),

        child,
      ],
    );
  }
}