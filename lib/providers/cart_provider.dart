import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import '../models/plant.dart';

class CartProvider with ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  void addToCart(Plant plant) {
    final index = _items.indexWhere((item) => item.plant.id == plant.id);
    if (index >= 0) {
      _items[index].quantity += 1;
    } else {
      _items.add(CartItem(plant: plant));
    }
    notifyListeners();
  }

  void removeFromCart(Plant plant) {
    _items.removeWhere((item) => item.plant.id == plant.id);
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  double get total {
    double sum = 0;
    for (var item in _items) {
      sum += item.plant.price * item.quantity;
    }
    return sum;
  }
}
