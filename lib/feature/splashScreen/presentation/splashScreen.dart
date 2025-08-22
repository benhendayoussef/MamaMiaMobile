import 'package:flutter/material.dart';
import 'package:mama_mia/routes/AppRoutes.dart';
import 'dart:math' as math;

import '../../../shared/widgets/LoadingWidget.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  double _opacity = 0.0;
  late AnimationController _logoController;
  late AnimationController _dotsController;
  late AnimationController _backgroundController;
  late AnimationController _splashController;
  late Animation<double> _logoScale;
  late Animation<double> _logoRotation;
  late Animation<Offset> _logoSlide;

  @override
  void initState() {
    super.initState();

    // Initialize animation controllers
    _logoController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _dotsController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _backgroundController = AnimationController(
      duration: const Duration(seconds: 20),
      vsync: this,
    );

    _splashController = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    );

    // Create logo animations
    _logoScale = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _logoController,
      curve: const Interval(0.0, 0.6, curve: Curves.elasticOut),
    ));

    _logoRotation = Tween<double>(
      begin: -0.2,
      end: 0.0,
    ).animate(CurvedAnimation(
      parent: _logoController,
      curve: const Interval(0.0, 0.8, curve: Curves.easeOutBack),
    ));

    _logoSlide = Tween<Offset>(
      begin: const Offset(0, -0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _logoController,
      curve: const Interval(0.2, 0.8, curve: Curves.easeOutCubic),
    ));

    // Start animations
    Future.delayed(const Duration(milliseconds: 300), () {
      setState(() {
        _opacity = 1.0;
      });
      _logoController.forward();
      _backgroundController.repeat();
      _splashController.repeat();

      // Start dots animation after logo animation
      Future.delayed(const Duration(milliseconds: 1000), () {
        _dotsController.repeat();
      });

      checkToken();
    });
  }

  @override
  void dispose() {
    _logoController.dispose();
    _dotsController.dispose();
    _backgroundController.dispose();
    _splashController.dispose();
    super.dispose();
  }

  Future<void> checkToken() async {
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(context, AppRoutes.login);
    });
  }

  Widget _buildFloatingBubble({
    required double size,
    required double initialX,
    required double initialY,
    required double speed,
    required Color color,
  }) {
    return AnimatedBuilder(
      animation: _backgroundController,
      builder: (context, child) {
        final progress = _backgroundController.value;
        final y = initialY + (progress * speed * 2 - speed);
        final x = initialX + math.sin(progress * math.pi * 2) * 30;

        return Positioned(
          left: x,
          top: y % MediaQuery.of(context).size.height,
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.3),
                  blurRadius: 10,
                  spreadRadius: 2,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSplashElement({
    required double size,
    required double initialX,
    required double initialY,
    required Color color,
    required double rotationSpeed,
  }) {
    return AnimatedBuilder(
      animation: _splashController,
      builder: (context, child) {
        final progress = _splashController.value;
        final rotation = progress * rotationSpeed * 2 * math.pi;
        final scale = 1.0 + math.sin(progress * math.pi * 4) * 0.2;

        return Positioned(
          left: initialX,
          top: initialY,
          child: Transform.rotate(
            angle: rotation,
            child: Transform.scale(
              scale: scale,
              child: Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(size * 0.3),
                  boxShadow: [
                    BoxShadow(
                      color: color.withOpacity(0.2),
                      blurRadius: 15,
                      spreadRadius: 3,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildWaveElement() {
    return AnimatedBuilder(
      animation: _backgroundController,
      builder: (context, child) {
        return CustomPaint(
          size: Size(MediaQuery.of(context).size.width, 200),
          painter: WavePainter(_backgroundController.value),
        );
      },
    );
  }

  Widget _buildJumpingDot(int index) {
    final delay = index * 0.15;

    return AnimatedBuilder(
      animation: _dotsController,
      builder: (context, child) {
        double animationProgress = (_dotsController.value + delay) % 1.0;

        double jumpOffset = 0.0;
        if (animationProgress < 0.5) {
          jumpOffset = -20 * (animationProgress * 2);
        } else {
          jumpOffset = -20 * (2 - animationProgress * 2);
        }

        return Transform.translate(
          offset: Offset(0, jumpOffset),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 6),
            width: 12,
            height: 12,
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Theme.of(context).colorScheme.primary.withOpacity(0.8),
              Theme.of(context).colorScheme.secondary.withOpacity(0.6),
            ],
            stops: const [0.1, 1.0],
          ),
        ),
        child: Stack(
          children: [
            // Background animated waves
            Positioned(
              bottom: 0,
              left: 0,
              child: _buildWaveElement(),
            ),

            _buildFloatingBubble(
              size: 80,
              initialX: screenWidth * 0.2,
              initialY: screenHeight * 0.6,
              speed: 80,
              color: Colors.white.withOpacity(0.08),
            ),
            _buildFloatingBubble(
              size: 35,
              initialX: screenWidth * 0.7,
              initialY: screenHeight * 0.1,
              speed: 120,
              color: Colors.white.withOpacity(0.12),
            ),


            // Splash elements
            _buildSplashElement(
              size: 100,
              initialX: screenWidth * 0.05,
              initialY: screenHeight * 0.15,
              color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
              rotationSpeed: 0.5,
            ),
            _buildSplashElement(
              size: 70,
              initialX: screenWidth * 0.85,
              initialY: screenHeight * 0.25,
              color: Theme.of(context).colorScheme.secondary.withOpacity(0.15),
              rotationSpeed: -0.3,
            ),
            _buildSplashElement(
              size: 90,
              initialX: screenWidth * 0.1,
              initialY: screenHeight * 0.75,
              color: Theme.of(context).colorScheme.onPrimary.withOpacity(0.05),
              rotationSpeed: 0.4,
            ),
            _buildSplashElement(
              size: 60,
              initialX: screenWidth * 0.8,
              initialY: screenHeight * 0.8,
              color: Theme.of(context).colorScheme.primary.withOpacity(0.08),
              rotationSpeed: -0.6,
            ),

            // Main content
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Animated Logo
                  AnimatedBuilder(
                    animation: _logoController,
                    builder: (context, child) {
                      return SlideTransition(
                        position: _logoSlide,
                        child: Transform.scale(
                          scale: _logoScale.value,
                          child: Transform.rotate(
                            angle: _logoRotation.value,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 130.0,vertical: 20.0),
                              child: Container(
                                child: Image.asset(
                                  'assets/images/Logo.png',
                                  width: double.infinity,
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),

                  // Animated Text
                  AnimatedOpacity(
                    opacity: _opacity,
                    duration: const Duration(seconds: 1),
                    child: TweenAnimationBuilder<double>(
                      tween: Tween(begin: 50.0, end: 0.0),
                      duration: const Duration(milliseconds: 1500),
                      curve: Curves.easeOutBack,
                      builder: (context, offset, child) {
                        return Transform.translate(
                          offset: Offset(0, offset),
                          child: child,
                        );
                      },
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Text(
                              'Mama Mia',
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 36,
                                shadows: [
                                  Shadow(
                                    color: Colors.black.withOpacity(0.3),
                                    offset: const Offset(4, 4),
                                    blurRadius: 13,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Le plaisir au quotidien.",
                            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                              color: Colors.white.withOpacity(0.9),
                              fontSize: 26,
                              fontWeight: FontWeight.w300,
                              shadows: [
                                Shadow(
                                  color: Colors.black.withOpacity(0.3),
                                  offset: const Offset(3, 3),
                                  blurRadius: 8,
                                ),
                              ],

                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 60),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class WavePainter extends CustomPainter {
  final double animationValue;

  WavePainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.2)
      ..style = PaintingStyle.fill;

    final path = Path();
    final waveHeight = 30.0;
    final waveLength = size.width / 2;

    path.moveTo(0, size.height);

    for (double x = 0; x <= size.width; x += 1) {
      final y = size.height - 50 +
          math.sin((x / waveLength * 2 * math.pi) + (animationValue * 2 * math.pi)) * waveHeight;
      path.lineTo(x, y);
    }

    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    canvas.drawPath(path, paint);

    // Second wave with different phase and opacity
    final paint2 = Paint()
      ..color = Colors.white.withOpacity(0.05)
      ..style = PaintingStyle.fill;

    final path2 = Path();
    path2.moveTo(0, size.height);

    for (double x = 0; x <= size.width; x += 1) {
      final y = size.height - 30 +
          math.sin((x / waveLength * 2 * math.pi) + (animationValue * 2 * math.pi) + math.pi) * (waveHeight * 0.7);
      path2.lineTo(x, y);
    }

    path2.lineTo(size.width, size.height);
    path2.lineTo(0, size.height);
    path2.close();

    canvas.drawPath(path2, paint2);
  }

  @override
  bool shouldRepaint(WavePainter oldDelegate) => oldDelegate.animationValue != animationValue;
}