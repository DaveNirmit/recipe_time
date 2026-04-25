import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../data/dummy_recipes.dart';

class RecipeDetailScreen extends StatefulWidget {
  final Recipe recipe;

  const RecipeDetailScreen({super.key, required this.recipe});

  @override
  State<RecipeDetailScreen> createState() => _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends State<RecipeDetailScreen>
    with SingleTickerProviderStateMixin {
  late Box box;
  bool isFavorite = false;

  late AnimationController favController;
  late Animation<double> scaleAnim;

  @override
  void initState() {
    super.initState();

    box = Hive.box('favorites');
    isFavorite = box.containsKey(widget.recipe.title);

    favController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    scaleAnim = Tween<double>(begin: 1, end: 1.3).animate(
      CurvedAnimation(parent: favController, curve: Curves.easeOut),
    );
  }

  void toggleFavorite() {
    if (isFavorite) {
      box.delete(widget.recipe.title);
    } else {
      box.put(widget.recipe.title, widget.recipe.title);
    }

    setState(() => isFavorite = !isFavorite);

    favController.forward().then((_) {
      favController.reverse();
    });
  }

  @override
  void dispose() {
    favController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF6EC),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔥 HERO IMAGE
            Hero(
              tag: widget.recipe.image,
              child: Stack(
                children: [
                  Image.asset(
                    widget.recipe.image,
                    height: 260,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 260,
                        color: Colors.grey.shade200,
                        alignment: Alignment.center,
                        child:
                        Text(widget.recipe.image.split('/').last),
                      );
                    },
                  ),

                  // 🔥 BACK BUTTON
                  Positioned(
                    top: 40,
                    left: 10,
                    child: IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back,
                          color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // 🔥 TITLE + FAVORITE
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.recipe.title,
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  // ❤️ FAVORITE ANIMATION
                  ScaleTransition(
                    scale: scaleAnim,
                    child: IconButton(
                      onPressed: toggleFavorite,
                      icon: Icon(
                        isFavorite
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: Colors.red,
                        size: 28,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // 🔥 INFO CARDS
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment:
                MainAxisAlignment.spaceBetween,
                children: [
                  buildInfoCard(Icons.timer, widget.recipe.time),
                  buildInfoCard(Icons.people,
                      "${widget.recipe.servings}"),
                  buildInfoCard(Icons.star,
                      "${widget.recipe.rating}"),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // 🔥 INGREDIENTS
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "Ingredients",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 12),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Wrap(
                spacing: 10,
                runSpacing: 10,
                children: widget.recipe.ingredients
                    .map(
                      (item) => Chip(
                    label: Text(item),
                    backgroundColor:
                    Colors.orange.shade100,
                  ),
                )
                    .toList(),
              ),
            ),

            const SizedBox(height: 24),

            // 🔥 STEPS
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "Steps",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 12),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: widget.recipe.steps
                    .asMap()
                    .entries
                    .map(
                      (entry) => AnimatedContainer(
                    duration:
                    const Duration(milliseconds: 300),
                    margin:
                    const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                      BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Text("${entry.key + 1}. "),
                        Expanded(child: Text(entry.value)),
                      ],
                    ),
                  ),
                )
                    .toList(),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget buildInfoCard(IconData icon, String text) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: 90,
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
          )
        ],
      ),
      child: Column(
        children: [
          Icon(icon, size: 22),
          const SizedBox(height: 6),
          Text(text),
        ],
      ),
    );
  }
}