# 🍽️ Recipe Time - Flutter App

## 🚀 Overview
**Recipe Time** is a modern Flutter application designed to provide an interactive and visually rich cooking experience. The app allows users to explore recipes by category, search instantly, view detailed cooking instructions, and save favorites using local storage.

---

## ✨ Features

### 🎬 Animated Intro
- Smooth GSAP-style transition
- Logo moves dynamically into the Home Screen

### 🏠 Home Screen
- Hero carousel with featured recipes
- Clean category layout (Drinks, Breakfast, Lunch, Dinner, Snacks)
- Favorites section (stored locally)

### 🔍 Smart Search
- Real-time filtering inside each category
- Instant results while typing

### 🍲 Recipe System
- Detailed recipe pages
- Ingredients list (chips UI)
- Step-by-step cooking instructions

### ❤️ Favorites (Hive Storage)
- Save/remove recipes
- Persistent local storage
- Visible on home screen

### 🎨 UI/UX Highlights
- Hero animations (image expands to banner)
- Micro-interactions (favorite button animation)
- Clean, modern, food-focused design
- Placeholder system showing missing image names

---

## 🛠️ Technologies Used

- **Flutter** (UI Framework)
- **Dart** (Programming Language)
- **Hive** (Local Database)

---

## 📂 Project Structure
lib/
├── screens/
│ ├── intro_screen.dart
│ ├── home_screen.dart
│ ├── category_screen.dart
│ ├── recipe_detail_screen.dart
│
├── widgets/
│ ├── category_card.dart
│
├── data/
│ ├── dummy_recipes.dart



---

## ⚙️ Workflow

1. User launches the app → Intro animation plays  
2. Home screen loads with categories & carousel  
3. User selects a category  
4. Searches or browses recipes  
5. Clicks a recipe → detail screen opens with animation  
6. User can mark as favorite ❤️  
7. Data is stored locally using Hive  

---

## 📸 Screenshots
<img width="1919" height="1079" alt="Screenshot 2026-04-25 162859" src="https://github.com/user-attachments/assets/cf4c89de-5ce3-49a8-99e4-a08fd400b43f" />
<img width="1919" height="1079" alt="Screenshot 2026-04-25 162924" src="https://github.com/user-attachments/assets/e4196143-7d8a-4769-b0d6-4b09824e908a" />
<img width="1919" height="1076" alt="Screenshot 2026-04-25 163040" src="https://github.com/user-attachments/assets/656af89b-f2da-483b-8599-f596a50e50a3" />
<img width="1919" height="1079" alt="Screenshot 2026-04-25 163128" src="https://github.com/user-attachments/assets/abf9cd1e-9f48-4c2c-8b86-fd6a3716494d" />
---

## 🎥 Demo Video
https://drive.google.com/file/d/1yNH19Z3Mx96zsdihPbi1xHVYYB5MxwZt/view?usp=sharing

---

## 📌 Future Improvements

- Advanced search (ingredients-based)
- Online API integration
- User authentication
- Dark mode

---

## 👨‍💻 Author

Developed by **Nirmit**

---

## ⭐ Conclusion

This project demonstrates:
- Advanced Flutter UI design
- Animation handling
- Local storage integration (Hive)
- Clean architecture and UX thinking
