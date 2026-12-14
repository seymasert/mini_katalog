import 'package:flutter/material.dart';

import '../models/product.dart';
import '../state/cart.dart';
import '../widgets/cart_button.dart';

/// Ürün detay sayfası. Ürün bilgisi Route Arguments ile gelir.
class ProductDetailScreen extends StatelessWidget {
  static const routeName = '/detail';

  const ProductDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final product = ModalRoute.of(context)!.settings.arguments as Product;
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(product.category),
        actions: const [CartButton(), SizedBox(width: 8)],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Hero(
              tag: 'product-${product.id}',
              child: AspectRatio(
                aspectRatio: 1.2,
                child: Image.asset(product.image, fit: BoxFit.cover),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(product.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.star_rounded, color: Color(0xFFFFB300)),
              Text(' ${product.rating}  ·  ', style: const TextStyle(fontWeight: FontWeight.w600)),
              Icon(
                product.stock > 5 ? Icons.check_circle : Icons.warning_amber_rounded,
                size: 18,
                color: product.stock > 5 ? Colors.green : Colors.orange,
              ),
              Text(
                product.stock > 5 ? ' Stokta (${product.stock})' : ' Son ${product.stock} ürün!',
                style: const TextStyle(color: Colors.black54),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            product.formattedPrice,
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: colors.primary),
          ),
          const SizedBox(height: 16),
          const Text('Ürün Açıklaması', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          Text(product.description, style: const TextStyle(fontSize: 15, height: 1.5, color: Colors.black87)),
          const SizedBox(height: 100),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: ListenableBuilder(
            listenable: Cart.instance,
            builder: (context, _) {
              final quantity = Cart.instance.quantityOf(product);
              return FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: colors.secondary,
                  minimumSize: const Size.fromHeight(54),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                onPressed: () => Cart.instance.add(product),
                icon: const Icon(Icons.add_shopping_cart),
                label: Text(
                  quantity == 0 ? 'Sepete Ekle' : 'Sepete Ekle  (sepette $quantity adet)',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
