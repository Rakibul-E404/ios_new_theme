import 'package:flutter/material.dart';
import 'constants.dart';

/// Controller for managing the liquid glass effect and position.
class LiquidGlassController with ChangeNotifier {
  Offset _position = const Offset(0, 0); // Tracks the container's position
  bool _isDragging = false; // Tracks drag state
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  LiquidGlassController(TickerProvider vsync) {
    // Initialize animation controller
    _animationController = AnimationController(
      vsync: vsync,
      duration: LiquidGlassConstants.animationDuration,
    )..repeat(reverse: true);

    // Scale animation for subtle pulsating effect
    _scaleAnimation = Tween<double>(
      begin: LiquidGlassConstants.scaleBegin,
      end: LiquidGlassConstants.scaleEnd,
    ).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ),
    );
  }

  Offset get position => _position;
  bool get isDragging => _isDragging;
  Animation<double> get scaleAnimation => _scaleAnimation;
  AnimationController get animationController => _animationController;

  /// Updates the position of the glass container based on drag input.
  void updatePosition(DragUpdateDetails details, Size screenSize) {
    _position += details.delta;
    // Ensure the container stays within screen bounds
    // _position = Offset(
    //   _position.dx.clamp(0, screenSize.width - LiquidGlassConstants.containerSize),
    //   _position.dy.clamp(0, screenSize.height - LiquidGlassConstants.containerSize),
    // );
    notifyListeners();
  }

  /// Handles the start of a drag gesture.
  void onDragStart() {
    _isDragging = true;
    _animationController.stop(); // Pause animation during drag
    notifyListeners();
  }

  /// Handles the end of a drag gesture.
  void onDragEnd() {
    _isDragging = false;
    _animationController.repeat(reverse: true); // Resume animation
    notifyListeners();
  }

  /// Disposes the animation controller.
  void dispose() {
    _animationController.dispose();
  }
}