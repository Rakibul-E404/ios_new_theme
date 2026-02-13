import 'package:flutter/material.dart';

/// Constants for the Liquid Glass application.
class LiquidGlassConstants {
  // Image URL
  static const String backgroundImageUrl =
      'https://images.pexels.com/photos/2486168/pexels-photo-2486168.jpeg';

  // Container dimensions
  static const double containerSize = 300.0;
  static const double containerBorderRadius = 30.0;
  static const double blurSigma = 10.0;

  // Colors
  static const Color iconColor = Color(0xFF0988D1);
  static const Color glassTintColor = Colors.white;
  static const double glassTintOpacity = 0.1;
  static const Color borderColor = Colors.white;
  static const double borderOpacity = 0.9;
  static const Color shadowColor = Colors.black;
  static const double shadowOpacity = 0.1;

  // Animation
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const double scaleBegin = 0.95;
  static const double scaleEnd = 1.05;

  // Shadow
  static const double shadowBlurRadius = 10.0;
  static const double shadowSpreadRadius = 2.0;
}