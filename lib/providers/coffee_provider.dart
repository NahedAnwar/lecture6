import 'package:flutter/material.dart';
import '../models/coffee.dart';

class CoffeeProvider extends ChangeNotifier {
  final List<Coffee> _coffees = [

  Coffee(name: "Espresso", price: 2.5),
  Coffee(name: "Latte", price: 3.0),
  Coffee(name: "Cappuccino", price: 3.5),
  Coffee(name: "Americano", price: 2.8),
  Coffee(name: "Mocha", price: 4.0),
  Coffee(name: "Flat White", price: 3.7),
  Coffee(name: "Macchiato", price: 3.2),
  Coffee(name: "Turkish Coffee", price: 2.9),

  // Cold Coffee
  Coffee(name: "Iced Latte", price: 4.5),
  Coffee(name: "Cold Brew", price: 4.8),
  Coffee(name: "Frappuccino", price: 5.0),
  Coffee(name: "Iced Mocha", price: 4.6),

  // Desserts
  Coffee(name: "Cheesecake", price: 6.0),
  Coffee(name: "Chocolate Muffin", price: 3.5),
  Coffee(name: "Croissant", price: 2.7),
  Coffee(name: "Donut", price: 2.2),
  Coffee(name: "Brownie", price: 3.8),

  // Snacks
  Coffee(name: "Cookies", price: 1.8),
  Coffee(name: "Sandwich", price: 5.5),
  Coffee(name: "Pancakes", price: 6.5),

];

  List<Coffee> get coffees => _coffees;

  List<Coffee> get favorites =>
      _coffees.where((c) => c.isFavorite).toList();

  List<Coffee> get cart =>
      _coffees.where((c) => c.quantity > 0).toList();

  void toggleFavorite(Coffee coffee) {
    coffee.isFavorite = !coffee.isFavorite;
    notifyListeners();
  }

  void addToCart(Coffee coffee) {
    coffee.quantity++;
    notifyListeners();
  }

  void removeFromCart(Coffee coffee) {
    if (coffee.quantity > 0) {
      coffee.quantity--;
      notifyListeners();
    }
  }

  double get totalPrice {
    return _coffees.fold(
      0,
      (sum, item) => sum + item.price * item.quantity,
    );
  }
}