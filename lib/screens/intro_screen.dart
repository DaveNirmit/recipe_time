import 'package:flutter/material.dart';
import 'home_screen.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen>
    with SingleTickerProviderStateMixin {
  double progress = 0;
  bool isIntroCompleted = false;

  void onDragUpdate(DragUpdateDetails details) {
    setState(() {
      progress -= details.delta.dy / 600;
      progress = progress.clamp(0.0, 1.0);
    });
  }

  void onDragEnd(DragEndDetails details) {
    if (progress > 0.5) {
      animateTo(1);
    } else {
      animateTo(0);
    }
  }

  void animateTo(double target) {
    final controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    final animation = Tween(begin: progress, end: target).animate(
      CurvedAnimation(parent: controller, curve: Curves.easeOut),
    );

    animation.addListener(() {
      setState(() => progress = animation.value);

      // 🔥 MARK COMPLETE WHEN DONE
      if (animation.value == 1) {
        isIntroCompleted = true;
      }
    });

    controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 🔥 HOME ALWAYS ACTIVE
          HomeScreen(opacity: progress),

          // 🔥 INTRO ONLY WHILE NOT COMPLETED
          if (!isIntroCompleted)
            GestureDetector(
              onVerticalDragUpdate: onDragUpdate,
              onVerticalDragEnd: onDragEnd,
              child: buildIntroLayer(context),
            ),
        ],
      ),
    );
  }

  Widget buildIntroLayer(BuildContext context) {
    final size = MediaQuery.of(context).size;

    double startX = size.width / 2 - 80;
    double startY = size.height / 2 - 80;

    double endX = 12;
    double endY = 1;

    double x, y, scale, rotation;

    if (progress < 0.3) {
      double t = progress / 0.3;

      x = startX;
      y = startY + (40 * t);

      scale = 1 + (0.2 * t);
      rotation = 0.15 * t;
    } else {
      double t = (progress - 0.3) / 0.7;

      x = startX + (endX - startX) * t + 80 * (1 - t) * (1 - t);
      y = startY + (endY - startY) * t - 120 * (1 - t) * t;

      scale = 1.2 - (0.65 * t);
      rotation = (t - 0.5) * 0.6;
    }

    return Stack(
      children: [
        // 🔥 BACKGROUND
        Opacity(
          opacity: 1 - progress,
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFF2D3A9), Color(0xFFE6B980)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
        ),

        // 🔥 BIG TEXT
        Opacity(
          opacity: 1 - progress,
          child: Center(
            child: Text(
              "Recipe Time",
              style: TextStyle(
                fontSize: 60,
                fontWeight: FontWeight.bold,
                color: Colors.orange.withOpacity(0.3),
              ),
            ),
          ),
        ),

        // 🔥 LOGO ANIMATION
        Positioned(
          left: x,
          top: y,
          child: Transform.rotate(
            angle: rotation,
            child: Transform.scale(
              scale: scale,
              child: Image.asset(
                'assets/images/logo.png',
                width: 160,
              ),
            ),
          ),
        ),
      ],
    );
  }
}