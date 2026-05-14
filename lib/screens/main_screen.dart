import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'favorites_screen.dart';
import 'cart_screen.dart';
import 'categories_screen.dart';

class MainScreen extends StatefulWidget {
  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _index = 0;

  final screens = [
    HomeScreen(),
    FavoritesScreen(),
    CartScreen(),
     CategoriesScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[_index],
      bottomNavigationBar: BottomNavigationBar(
  currentIndex: _index,

  onTap: (value) {
    setState(() {
      _index = value;
    });
  },

  type: BottomNavigationBarType.fixed,

  backgroundColor: Colors.white,

  selectedItemColor: Colors.brown,

  unselectedItemColor: Colors.grey,

  selectedFontSize: 14,
  unselectedFontSize: 12,

  elevation: 10,

  items: const [

    BottomNavigationBarItem(
      icon: Icon(Icons.home),
      activeIcon: Icon(
        Icons.home,
        size: 30,
      ),
      label: "Home",
    ),

    BottomNavigationBarItem(
      icon: Icon(Icons.favorite_border),
      activeIcon: Icon(
        Icons.favorite,
        size: 30,
      ),
      label: "Favorites",
    ),

    BottomNavigationBarItem(
      icon: Icon(Icons.shopping_cart_outlined),
      activeIcon: Icon(
        Icons.shopping_cart,
        size: 30,
      ),
      label: "Cart",
    ),

    BottomNavigationBarItem(
      icon: Icon(Icons.category_outlined),
      activeIcon: Icon(
        Icons.category,
        size: 30,
      ),
      label: "Categories",
    ),
  ],
),
    );
  }
}