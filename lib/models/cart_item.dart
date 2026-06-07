// lib/models/cart_item.dart

import 'jersey.dart';

class CartItem {
  final Jersey jersey;
  int quantity;
  final String size;

  CartItem({
    required this.jersey,
    this.quantity = 1,
    required this.size,
  });

  double get total => jersey.price * quantity;
}
