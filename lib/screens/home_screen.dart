import 'package:flutter/material.dart';

import '../models/product.dart';
import '../services/product_service.dart';
import '../widgets/cart_button.dart';
import '../widgets/product_card.dart';
import 'product_detail_screen.dart';

/// Ana sayfa: banner, arama, kategori filtresi ve GridView ile ürün listesi
class HomeScreen extends StatefulWidget {
  static const routeName = '/';

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final Future<List<Product>> _productsFuture;
  String _search = '';
  String _category = 'Tümü';

  @override
  void initState() {
    super.initState();
    _productsFuture = ProductService.loadProducts();
  }

  List<Product> _applyFilters(List<Product> products) {
    final query = _search.trim().toLowerCase();
    return products.where((p) {
      final matchesCategory = _category == 'Tümü' || p.category == _category;
      final matchesSearch = query.isEmpty || p.name.toLowerCase().contains(query);
      return matchesCategory && matchesSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('TeknoVitrin', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22)),
            Text('Mini Katalog', style: TextStyle(fontSize: 13, color: Colors.black54)),
          ],
        ),
        actions: const [CartButton(), SizedBox(width: 8)],
      ),
      body: FutureBuilder<List<Product>>(
        future: _productsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Ürünler yüklenemedi: ${snapshot.error}'));
          }

          final allProducts = snapshot.data ?? [];
          final categories = ['Tümü', ...{for (final p in allProducts) p.category}];
          final products = _applyFilters(allProducts);

          return ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              // Banner görseli (Image.asset)
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset('assets/images/banner.png', fit: BoxFit.cover),
              ),
              const SizedBox(height: 16),

              // Arama kutusu
              TextField(
                onChanged: (value) => setState(() => _search = value),
                decoration: InputDecoration(
                  hintText: 'Ürün ara...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(vertical: 0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Kategori filtreleri
              SizedBox(
                height: 40,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final category = categories[index];
                    return ChoiceChip(
                      label: Text(category),
                      selected: _category == category,
                      onSelected: (_) => setState(() => _category = category),
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),

              Text('${products.length} ürün', style: const TextStyle(color: Colors.black54)),
              const SizedBox(height: 8),

              if (products.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(32),
                  child: Center(child: Text('Aramanıza uygun ürün bulunamadı.')),
                )
              else
                // GridView ile kart tabanlı ürün listesi
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: products.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 0.68,
                  ),
                  itemBuilder: (context, index) {
                    final product = products[index];
                    return ProductCard(
                      product: product,
                      // Route Arguments ile ürünü detay sayfasına taşıma
                      onTap: () => Navigator.pushNamed(
                        context,
                        ProductDetailScreen.routeName,
                        arguments: product,
                      ),
                    );
                  },
                ),
              const SizedBox(height: 24),
            ],
          );
        },
      ),
    );
  }
}
