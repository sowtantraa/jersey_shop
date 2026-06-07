// lib/data/cart_provider.dart

import 'package:flutter/foundation.dart';
import '../models/cart_item.dart';
import '../models/jersey.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  double get totalPrice => _items.fold(0.0, (sum, item) => sum + item.total);

  bool isInCart(String jerseyId) {
    return _items.any((item) => item.jersey.id == jerseyId);
  }

  void addToCart(Jersey jersey, {String size = 'M'}) {
    final existingIndex = _items.indexWhere(
      (item) => item.jersey.id == jersey.id && item.size == size,
    );

    if (existingIndex >= 0) {
      _items[existingIndex].quantity++;
    } else {
      _items.add(CartItem(jersey: jersey, size: size));
    }
    notifyListeners();
  }

  void removeFromCart(String jerseyId) {
    _items.removeWhere((item) => item.jersey.id == jerseyId);
    notifyListeners();
  }

  void incrementQuantity(String jerseyId) {
    final index = _items.indexWhere((item) => item.jersey.id == jerseyId);
    if (index >= 0) {
      _items[index].quantity++;
      notifyListeners();
    }
  }

  void decrementQuantity(String jerseyId) {
    final index = _items.indexWhere((item) => item.jersey.id == jerseyId);
    if (index >= 0) {
      if (_items[index].quantity > 1) {
        _items[index].quantity--;
      } else {
        _items.removeAt(index);
      }
      notifyListeners();
    }
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
