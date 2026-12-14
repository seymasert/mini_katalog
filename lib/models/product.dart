/// Ürün model sınıfı
/// JSON verisini Dart nesnesine (fromJson) ve tersine (toJson) dönüştürür.
class Product {
  final int id;
  final String name;
  final String category;
  final double price;
  final double rating;
  final int stock;
  final String image;
  final String description;

  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.rating,
    required this.stock,
    required this.image,
    required this.description,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      name: json['name'] as String,
      category: json['category'] as String,
      price: (json['price'] as num).toDouble(),
      rating: (json['rating'] as num).toDouble(),
      stock: json['stock'] as int,
      image: json['image'] as String,
      description: json['description'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'price': price,
      'rating': rating,
      'stock': stock,
      'image': image,
      'description': description,
    };
  }

  /// Fiyatı "1.899,90 ₺" biçiminde gösterir
  String get formattedPrice => formatPrice(price);
}

/// Basit Türk Lirası biçimlendirme (ekstra paket kullanmadan)
String formatPrice(double value) {
  final parts = value.toStringAsFixed(2).split('.');
  final digits = parts[0];
  final buffer = StringBuffer();
  for (int i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) buffer.write('.');
    buffer.write(digits[i]);
  }
  return '${buffer.toString()},${parts[1]} ₺';
}
