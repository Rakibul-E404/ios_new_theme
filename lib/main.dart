import 'package:flutter/material.dart';
import 'dart:ui';
import 'liquid_glass_controller.dart';
import 'constants.dart';

/// -------------------------------------------------------------------------------------
/// A screen that displays a movable glass-like container with a liquid animation effect.
/// -------------------------------------------------------------------------------------
class LiquidGlassScreen extends StatefulWidget {
  const LiquidGlassScreen({super.key});

  @override
  State<LiquidGlassScreen> createState() => _LiquidGlassScreenState();
}

class _LiquidGlassScreenState extends State<LiquidGlassScreen> with SingleTickerProviderStateMixin {
  late LiquidGlassController _controller;

  @override
  void initState() {
    super.initState();
    _controller = LiquidGlassController(this);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// Builds the background image widget with error handling.
  Widget _buildBackgroundImage() {
    return Positioned.fill(
      child: Image.network(
        LiquidGlassConstants.backgroundImageUrl,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return const Center(child: CircularProgressIndicator());
        },
        errorBuilder: (context, error, stackTrace) {
          return Container(
            color: Colors.grey[300],
            child: const Center(child: Text('Failed to load image', style: TextStyle(fontSize: 30),)),
          );
        },
      ),
    );
  }

  /// Builds the movable glass container widget.
  Widget _buildGlassContainer() {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Positioned(
          left: _controller.position.dx,
          top: _controller.position.dy,
          child: GestureDetector(
            onPanStart: (_) => _controller.onDragStart(),
            onPanUpdate: (details) => _controller.updatePosition(details, MediaQuery.of(context).size),
            onPanEnd: (_) => _controller.onDragEnd(),
            child: Transform.scale(
              scale: _controller.isDragging ? 1.0 : _controller.scaleAnimation.value,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(LiquidGlassConstants.containerBorderRadius),
                child: Container(
                  height: LiquidGlassConstants.containerSize,
                  width: LiquidGlassConstants.containerSize,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: LiquidGlassConstants.borderColor.withOpacity(LiquidGlassConstants.borderOpacity),
                      width: 1,
                    ),
                    borderRadius: BorderRadius.circular(LiquidGlassConstants.containerBorderRadius),
                    boxShadow: [
                      BoxShadow(
                        color: LiquidGlassConstants.shadowColor.withOpacity(LiquidGlassConstants.shadowOpacity),
                        blurRadius: LiquidGlassConstants.shadowBlurRadius,
                        spreadRadius: LiquidGlassConstants.shadowSpreadRadius,
                      ),
                    ],
                  ),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(
                      sigmaX: LiquidGlassConstants.blurSigma,
                      sigmaY: LiquidGlassConstants.blurSigma,
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(LiquidGlassConstants.containerBorderRadius),
                        color: LiquidGlassConstants.glassTintColor.withOpacity(LiquidGlassConstants.glassTintOpacity),
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.flutter_dash,
                          size: 100,
                          color: LiquidGlassConstants.iconColor,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          _buildBackgroundImage(),
          _buildGlassContainer(),
        ],
      ),
    );
  }
}

/// Entry point of the application.
void main() {
  runApp(const LiquidGlassApp());
}

/// The main application widget.
class LiquidGlassApp extends StatelessWidget {
  const LiquidGlassApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LiquidGlassScreen(),
    );
  }
}









