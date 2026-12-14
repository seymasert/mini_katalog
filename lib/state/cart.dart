import 'package:flutter/foundation.dart';

import '../models/product.dart';

/// Basit sepet yönetimi (simülasyon).
/// ChangeNotifier sayesinde sepet değiştiğinde dinleyen ekranlar güncellenir.
class Cart extends ChangeNotifier {
  Cart._();
  static final Cart instance = Cart._();

  final Map<int, Product> _products = {};
  final Map<int, int> _quantities = {};

  List<Product> get products => _products.values.toList();

  int quantityOf(Product product) => _quantities[product.id] ?? 0;

  int get totalCount => _quantities.values.fold(0, (sum, q) => sum + q);

  double get totalPrice =>
      _products.values.fold(0.0, (sum, p) => sum + p.price * quantityOf(p));

  void add(Product product) {
    _products[product.id] = product;
    _quantities[product.id] = quantityOf(product) + 1;
    notifyListeners();
  }

  void decrease(Product product) {
    final current = quantityOf(product);
    if (current <= 1) {
      remove(product);
    } else {
      _quantities[product.id] = current - 1;
      notifyListeners();
    }
  }

  void remove(Product product) {
    _products.remove(product.id);
    _quantities.remove(product.id);
    notifyListeners();
  }

  void clear() {
    _products.clear();
    _quantities.clear();
    notifyListeners();
  }
}
