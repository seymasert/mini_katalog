import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../models/product.dart';

/// Ürün verilerini assets/data/products.json dosyasından okur.
/// (Gerçek bir API'den veri çekmenin simülasyonu)
class ProductService {
  static Future<List<Product>> loadProducts() async {
    // Ağ gecikmesini simüle etmek için kısa bir bekleme
    await Future.delayed(const Duration(milliseconds: 400));

    final jsonString = await rootBundle.loadString('assets/data/products.json');
    final List<dynamic> jsonList = jsonDecode(jsonString) as List<dynamic>;

    return jsonList.map((item) => Product.fromJson(item as Map<String, dynamic>)).toList();
  }
}
