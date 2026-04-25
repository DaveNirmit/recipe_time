class Recipe {
  final String title;
  final String image;
  final String time;
  final int servings;
  final double rating;
  final List<String> ingredients;
  final List<String> steps;

  Recipe({
    required this.title,
    required this.image,
    required this.time,
    required this.servings,
    required this.rating,
    required this.ingredients,
    required this.steps,
  });
}

Map<String, List<Recipe>> recipeData = {
  // 🍛 LUNCH (AUTHENTIC INDIAN)
  "Lunch": [
    Recipe(
      title: "Dal Bhat",
      image: "assets/images/dal_bhat.png",
      time: "35 min",
      servings: 3,
      rating: 4.8,
      ingredients: ["Dal", "Rice", "Ghee"],
      steps: ["Cook dal", "Boil rice", "Serve together"],
    ),
    Recipe(
      title: "Indian Thali",
      image: "assets/images/thali.png",
      time: "40 min",
      servings: 2,
      rating: 4.9,
      ingredients: ["Roti", "Sabzi", "Dal", "Rice"],
      steps: ["Prepare dishes", "Arrange thali", "Serve"],
    ),
    Recipe(
      title: "Rajma Chawal",
      image: "assets/images/rajma_chawal.png",
      time: "30 min",
      servings: 3,
      rating: 4.6,
      ingredients: ["Rajma", "Rice", "Spices"],
      steps: ["Cook rajma", "Boil rice", "Serve hot"],
    ),
    Recipe(
      title: "Chole Bhature",
      image: "assets/images/chole_bhature.png",
      time: "45 min",
      servings: 3,
      rating: 4.9,
      ingredients: ["Chole", "Flour", "Spices"],
      steps: ["Prepare chole", "Fry bhature", "Serve"],
    ),
    Recipe(
      title: "Veg Pulao",
      image: "assets/images/veg_pulao.png",
      time: "25 min",
      servings: 2,
      rating: 4.5,
      ingredients: ["Rice", "Vegetables", "Spices"],
      steps: ["Cook rice", "Add veggies", "Mix and serve"],
    ),
  ],

  // 🍳 BREAKFAST
  "Breakfast": [
    Recipe(
      title: "Poha",
      image: "assets/images/poha.png",
      time: "12 min",
      servings: 2,
      rating: 4.4,
      ingredients: ["Poha", "Peanuts", "Spices"],
      steps: ["Soak poha", "Cook with spices", "Serve"],
    ),
    Recipe(
      title: "Upma",
      image: "assets/images/upma.png",
      time: "15 min",
      servings: 2,
      rating: 4.3,
      ingredients: ["Rava", "Vegetables", "Spices"],
      steps: ["Roast rava", "Cook with water", "Serve"],
    ),
    Recipe(
      title: "Masala Dosa",
      image: "assets/images/dosa.png",
      time: "20 min",
      servings: 2,
      rating: 4.8,
      ingredients: ["Batter", "Potato filling"],
      steps: ["Spread dosa", "Add filling", "Fold and serve"],
    ),
    Recipe(
      title: "Aloo Paratha",
      image: "assets/images/aloo_paratha.png",
      time: "25 min",
      servings: 2,
      rating: 4.7,
      ingredients: ["Wheat flour", "Potato", "Spices"],
      steps: ["Prepare dough", "Stuff filling", "Cook"],
    ),
  ],

  // 🌙 DINNER (FANCY + LIGHT)
  "Dinner": [
    Recipe(
      title: "Paneer Tikka",
      image: "assets/images/paneer_tikka.png",
      time: "25 min",
      servings: 2,
      rating: 4.7,
      ingredients: ["Paneer", "Spices", "Curd"],
      steps: ["Marinate paneer", "Grill", "Serve"],
    ),
    Recipe(
      title: "Creamy Pasta",
      image: "assets/images/pasta.png",
      time: "20 min",
      servings: 2,
      rating: 4.6,
      ingredients: ["Pasta", "Cream", "Cheese"],
      steps: ["Boil pasta", "Prepare sauce", "Mix"],
    ),
    Recipe(
      title: "Veg Soup",
      image: "assets/images/veg_soup.png",
      time: "15 min",
      servings: 2,
      rating: 4.2,
      ingredients: ["Vegetables", "Water"],
      steps: ["Boil veggies", "Blend", "Serve"],
    ),
    Recipe(
      title: "Grilled Sandwich",
      image: "assets/images/sandwich.png",
      time: "15 min",
      servings: 2,
      rating: 4.3,
      ingredients: ["Bread", "Cheese", "Veggies"],
      steps: ["Prepare filling", "Grill", "Serve"],
    ),
  ],

  // 🥤 DRINKS
  "Drinks": [
    Recipe(
      title: "Cold Coffee",
      image: "assets/images/cold_coffee.png",
      time: "10 min",
      servings: 2,
      rating: 4.6,
      ingredients: ["Milk", "Coffee", "Ice"],
      steps: ["Blend", "Serve chilled"],
    ),
    Recipe(
      title: "Mango Shake",
      image: "assets/images/mango_shake.png",
      time: "8 min",
      servings: 2,
      rating: 4.8,
      ingredients: ["Mango", "Milk"],
      steps: ["Blend mango", "Add milk", "Serve"],
    ),
    Recipe(
      title: "Orange Juice",
      image: "assets/images/orange_juice.png",
      time: "5 min",
      servings: 1,
      rating: 4.5,
      ingredients: ["Orange"],
      steps: ["Extract juice", "Serve"],
    ),
    Recipe(
      title: "Mint Mojito",
      image: "assets/images/mint_mojito.png",
      time: "7 min",
      servings: 1,
      rating: 4.7,
      ingredients: ["Mint", "Lemon", "Soda"],
      steps: ["Crush mint", "Add soda", "Serve"],
    ),
    Recipe(
      title: "Watermelon Juice",
      image: "assets/images/watermelon.png",
      time: "6 min",
      servings: 1,
      rating: 4.4,
      ingredients: ["Watermelon"],
      steps: ["Blend", "Serve chilled"],
    ),
  ],

  // 🍟 SNACKS
  "Snacks": [
    Recipe(
      title: "Vada Pav",
      image: "assets/images/vada_pav.png",
      time: "20 min",
      servings: 2,
      rating: 4.8,
      ingredients: ["Potato", "Bread"],
      steps: ["Prepare vada", "Assemble", "Serve"],
    ),
    Recipe(
      title: "French Fries",
      image: "assets/images/fries.png",
      time: "20 min",
      servings: 2,
      rating: 4.5,
      ingredients: ["Potatoes", "Oil"],
      steps: ["Cut potatoes", "Fry", "Serve"],
    ),
    Recipe(
      title: "Samosa",
      image: "assets/images/samosa.png",
      time: "30 min",
      servings: 3,
      rating: 4.6,
      ingredients: ["Potato", "Flour"],
      steps: ["Prepare filling", "Shape", "Fry"],
    ),
    Recipe(
      title: "Pani Puri",
      image: "assets/images/pani_puri.png",
      time: "15 min",
      servings: 2,
      rating: 4.9,
      ingredients: ["Puri", "Water", "Masala"],
      steps: ["Prepare filling", "Assemble", "Serve"],
    ),
  ],
};