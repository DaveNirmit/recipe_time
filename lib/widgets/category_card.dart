import 'package:flutter/material.dart';
import '../screens/category_screen.dart';

class CategoryCard extends StatefulWidget {
  final String title;

  const CategoryCard({super.key, required this.title});

  @override
  State<CategoryCard> createState() => _CategoryCardState();
}

class _CategoryCardState extends State<CategoryCard> {
  bool isPressed = false;

  String getImage() {
    switch (widget.title) {
      case "Lunch":
        return "assets/images/lunch.png";
      case "Breakfast":
        return "assets/images/breakfast.png";
      case "Dinner":
        return "assets/images/dinner.png";
      case "Drinks":
        return "assets/images/drinks.png";
      case "Snacks":
        return "assets/images/snacks.png";
      default:
        return "assets/images/default.png";
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => isPressed = true),
      onTapUp: (_) => setState(() => isPressed = false),
      onTapCancel: () => setState(() => isPressed = false),

      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => CategoryScreen(title: widget.title),
          ),
        );
      },

      child: AnimatedScale(
        scale: isPressed ? 0.95 : 1,
        duration: const Duration(milliseconds: 120),
        child: Container(
          height: 110,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Stack(
              children: [
                // 🔥 IMAGE OR PLACEHOLDER TEXT
                Image.asset(
                  getImage(),
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey.shade200,
                      alignment: Alignment.center,
                      child: Text(
                        getImage().split('/').last,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.black54,
                        ),
                      ),
                    );
                  },
                ),

                // 🔥 GRADIENT OVERLAY
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.black.withOpacity(0.4),
                        Colors.transparent,
                      ],
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                    ),
                  ),
                ),

                // 🔥 TITLE
                Positioned(
                  left: 12,
                  bottom: 10,
                  child: Text(
                    widget.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}