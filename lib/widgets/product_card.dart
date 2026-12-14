import 'package:flutter/material.dart';

import '../models/product.dart';
import '../state/cart.dart';

/// GridView içinde kullanılan ürün kartı
class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;

  const ProductCard({super.key, required this.product, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      elevation: 0,
      color: Colors.white,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero animasyonu ile detay sayfasına geçişte görsel büyür
            Expanded(
              child: Hero(
                tag: 'product-${product.id}',
                child: Image.asset(product.image, width: double.infinity, fit: BoxFit.cover),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 8, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      const Icon(Icons.star_rounded, size: 16, color: Color(0xFFFFB300)),
                      Text(' ${product.rating}', style: const TextStyle(fontSize: 12, color: Colors.black54)),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          product.formattedPrice,
                          style: TextStyle(fontWeight: FontWeight.bold, color: colors.primary, fontSize: 14),
                        ),
                      ),
                      SizedBox(
                        width: 34,
                        height: 34,
                        child: IconButton.filled(
                          padding: EdgeInsets.zero,
                          iconSize: 20,
                          style: IconButton.styleFrom(backgroundColor: colors.secondary),
                          tooltip: 'Sepete ekle',
                          onPressed: () {
                            Cart.instance.add(product);
                            ScaffoldMessenger.of(context)
                              ..hideCurrentSnackBar()
                              ..showSnackBar(
                                SnackBar(
                                  content: Text('${product.name} sepete eklendi'),
                                  duration: const Duration(seconds: 1),
                                ),
                              );
                          },
                          icon: const Icon(Icons.add, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
