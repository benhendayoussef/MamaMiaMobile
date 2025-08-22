import 'package:flutter/material.dart';

class LoadingAnimation extends StatefulWidget {
  final double circleSize;
  final Color circleColor;
  final double spaceBetween;
  final double travelDistance;

  const LoadingAnimation({
    Key? key,
    this.circleSize = 15.0,
    this.circleColor = Colors.white,
    this.spaceBetween = 15.0,
    this.travelDistance = 20.0,
  }) : super(key: key);

  @override
  State<LoadingAnimation> createState() => _LoadingAnimationState();
}

class _LoadingAnimationState extends State<LoadingAnimation>
    with TickerProviderStateMixin {
  late List<AnimationController> _controllers;
  late List<Animation<double>> _animations;

  @override
  void initState() {
    super.initState();

    _controllers = List.generate(3, (index) {
      return AnimationController(
        duration: const Duration(milliseconds: 1200),
        vsync: this,
      );
    });

    _animations = _controllers.map((controller) {
      return Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: controller,
          curve: const Interval(0.0, 0.5),
        ),
      );
    }).toList();

    // Start animations with staggered delays
    for (int i = 0; i < _controllers.length; i++) {
      Future.delayed(Duration(milliseconds: i * 100), () {
        if (mounted) {
          _controllers[i].repeat();
        }
      });
    }
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(_animations.length * 2 - 1, (index) {
        if (index % 2 == 0) {
          // Circle
          int circleIndex = index ~/ 2;
          return AnimatedBuilder(
            animation: _animations[circleIndex],
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(0, -_animations[circleIndex].value * widget.travelDistance),
                child: Container(
                  width: widget.circleSize,
                  height: widget.circleSize,
                  decoration: BoxDecoration(
                    color: widget.circleColor,
                    shape: BoxShape.circle,
                  ),
                ),
              );
            },
          );
        } else {
          // Spacer
          return SizedBox(width: widget.spaceBetween);
        }
      }),
    );
  }
}
