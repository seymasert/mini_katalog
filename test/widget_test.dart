import 'package:flutter_test/flutter_test.dart';

import 'package:mini_katalog/main.dart';
import 'package:mini_katalog/models/product.dart';

void main() {
  test('Product fromJson / toJson dönüşümü', () {
    final json = {
      'id': 1,
      'name': 'Test Ürün',
      'category': 'Ses',
      'price': 1899.9,
      'rating': 4.5,
      'stock': 10,
      'image': 'assets/images/kulaklik.png',
      'description': 'Açıklama',
    };
    final product = Product.fromJson(json);
    expect(product.name, 'Test Ürün');
    expect(product.toJson()['price'], 1899.9);
    expect(product.formattedPrice, '1.899,90 ₺');
  });

  testWidgets('Uygulama açılıyor', (tester) async {
    await tester.pumpWidget(const MiniKatalogApp());
    expect(find.text('TeknoVitrin'), findsOneWidget);
    // Yükleme simülasyonundaki gecikmenin tamamlanmasını bekle
    await tester.pump(const Duration(seconds: 1));
  });
}
