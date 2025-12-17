import 'package:flutter/material.dart';
import '../models/product.dart';

class CartProvider with ChangeNotifier {
  // key = productId
  final Map<String, Product> _items = {};

  Map<String, Product> get items => _items;

  // total item count (for badge)
  int get itemCount => _items.length;

  // total price
  double get totalAmount {
    double total = 0;
    for (var item in _items.values) {
      total += item.price * item.quantity;
    }
    return total;
  }

  // Increment quantity
  void incrementQuantity(String id) {
    if (_items.containsKey(id)) {
      _items[id]!.quantity++;
      notifyListeners();
    }
  }

  // Decrement quantity
  void decrementQuantity(String id) {
    if (_items.containsKey(id)) {
      if (_items[id]!.quantity > 1) {
        _items[id]!.quantity--;
      } else {
        _items.remove(id);
      }
      notifyListeners();
    }
  }

  // ADD TO CART
  void addItem(Product product) {
    if (_items.containsKey(product.id)) {
      _items.update(
        product.id,
        (existing) => Product(
          id: existing.id,
          name: existing.name,
          price: existing.price,
          image: existing.image,
          quantity: existing.quantity + 1,
          category: existing.category,
          description: existing.description,
        ),
      );
    } else {
      _items.putIfAbsent(
        product.id,
        () => Product(
          id: product.id,
          name: product.name,
          price: product.price,
          image: product.image,
          quantity: 1,
          category: product.category,
          description: product.description,
        ),
      );
    }
    notifyListeners();
  }

  // REMOVE SINGLE ITEM
  void removeSingleItem(String productId) {
    if (!_items.containsKey(productId)) return;

    if (_items[productId]!.quantity > 1) {
      _items.update(
        productId,
        (existing) => Product(
          id: existing.id,
          name: existing.name,
          price: existing.price,
          image: existing.image,
          quantity: existing.quantity - 1,
          category: existing.category,
          description: existing.description,
        ),
      );
    } else {
      _items.remove(productId);
    }
    notifyListeners();
  }

  // REMOVE ITEM COMPLETELY
  void removeItem(String productId) {
    _items.remove(productId);
    notifyListeners();
  }

  // CLEAR CART
  void clear() {
    _items.clear();
    notifyListeners();
  }
}
