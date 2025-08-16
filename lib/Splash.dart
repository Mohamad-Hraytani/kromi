import 'package:flutter/material.dart';
import 'dart:math';

class SwappingImagesAnimation extends StatefulWidget {
  const SwappingImagesAnimation({super.key});

  @override
  State<SwappingImagesAnimation> createState() => _SwappingImagesAnimationState();
}

class _SwappingImagesAnimationState extends State<SwappingImagesAnimation> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> rotation;
  late Animation<double> collapse;
  late Animation<double> fade;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000 ),
    );

    // دورة كاملة (360 درجة)
    rotation = Tween<double>(begin: 0, end: 2 * pi).animate(CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.6, curve: Curves.easeInOut),
    ));

    // تقارب نحو المركز
    collapse = Tween<double>(begin: 150, end: 0).animate(CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.6, 0.9, curve: Curves.easeIn),
    ));

    // تلاشي
    fade = Tween<double>(begin: 1, end: 0).animate(CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.9, 1.0, curve: Curves.easeOut),
    ));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildImage(String path, double angle, double offset, Alignment origin) {
    return Transform.translate(
      offset: Offset(0, offset),
      child: Transform.rotate(
        angle: angle,
        origin: Offset(0, -offset),
        alignment: origin,
        child: Opacity(
          opacity: fade.value,
          child: Image.asset(path, width: 100),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, __) {
        return Center(
          child: Stack(
            alignment: Alignment.center,
            children: [
              _buildImage('assets/5883957938727537190.jpg', rotation.value, collapse.value, Alignment.bottomCenter),
              _buildImage('assets/5883957938727537191.jpg', -rotation.value, -collapse.value, Alignment.topCenter),
            ],
          ),
        );
      },
    );
  }
}
