import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../widgets/category_card.dart';

class HomeScreen extends StatefulWidget {
  final double opacity;

  const HomeScreen({super.key, required this.opacity});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  PageController controller = PageController(viewportFraction: 0.9);
  int currentPage = 0;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), autoSlide);
  }

  void autoSlide() async {
    while (true) {
      await Future.delayed(const Duration(seconds: 3));

      if (!controller.hasClients) return;

      currentPage = (currentPage + 1) % 3;

      controller.animateToPage(
        currentPage,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  Widget buildFavorites() {
    final box = Hive.box('favorites');
    final items = box.keys.toList();

    if (items.isEmpty) return const SizedBox();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Favorites",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: items.length,
              itemBuilder: (context, index) {
                return Container(
                  margin: const EdgeInsets.only(right: 10),
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: Colors.orange.shade200,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: Text(items[index]),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: widget.opacity,
      child: Scaffold(
        backgroundColor: const Color(0xFFFDF6EC),
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER
              SizedBox(
                height: 100,
                child: Stack(
                  children: [
                    Positioned(
                      left: 180,
                      top: 35,
                      child: TweenAnimationBuilder<double>(
                        tween:
                        Tween(begin: 0, end: widget.opacity),
                        duration:
                        const Duration(milliseconds: 600),
                        builder: (context, value, child) {
                          return Opacity(
                            opacity: value,
                            child: const Text(
                              "Recipe Time",
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),

              // CAROUSEL
              SizedBox(
                height: 200,
                child: PageView(
                  controller: controller,
                  children: [
                    buildBanner("Cold Coffee", "assets/images/cold_coffee_banner.png"),
                    buildBanner("Fruit Mojito", "assets/images/mojito_banner.png"),
                    buildBanner("Healthy Breakfast", "assets/images/breakfast_banner.png"),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // FAVORITES
              buildFavorites(),
              const SizedBox(height: 20),

              // TITLE
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  "Categories",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // CATEGORY GRID
              Expanded(
                child: Padding(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      Row(
                        children: const [
                          Expanded(
                              child:
                              CategoryCard(title: "Drinks")),
                          SizedBox(width: 16),
                          Expanded(
                              child: CategoryCard(
                                  title: "Breakfast")),
                        ],
                      ),
                      SizedBox(height: 16),
                      Row(
                        children: const [
                          Expanded(
                              child:
                              CategoryCard(title: "Lunch")),
                          SizedBox(width: 16),
                          Expanded(
                              child:
                              CategoryCard(title: "Dinner")),
                        ],
                      ),
                      SizedBox(height: 16),
                      const Row(
                        children: [
                          Expanded(
                              child:
                              CategoryCard(title: "Snacks")),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildBanner(String title, String imagePath) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
            Image.asset(
              imagePath,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.grey.shade300,
                  alignment: Alignment.center,
                  child: Text(imagePath.split('/').last),
                );
              },
            ),

            // 🔥 Gradient overlay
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

            // 🔥 Title
            Positioned(
              left: 16,
              bottom: 16,
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}