import 'package:flutter/material.dart';

import 'screens/cart_screen.dart';
import 'screens/home_screen.dart';
import 'screens/product_detail_screen.dart';

void main() {
  runApp(const MiniKatalogApp());
}

class MiniKatalogApp extends StatelessWidget {
  const MiniKatalogApp({super.key});

  static const Color primary = Color(0xFF3B2A8C);
  static const Color accent = Color(0xFFFF8C3C);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TeknoVitrin',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primary,
          primary: primary,
          secondary: accent,
        ),
        scaffoldBackgroundColor: const Color(0xFFF6F5FB),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF6F5FB),
          foregroundColor: Color(0xFF1E1B3A),
          elevation: 0,
          centerTitle: false,
        ),
      ),
      // Named Routes (isimlendirilmiş rotalar)
      initialRoute: HomeScreen.routeName,
      routes: {
        HomeScreen.routeName: (context) => const HomeScreen(),
        ProductDetailScreen.routeName: (context) => const ProductDetailScreen(),
        CartScreen.routeName: (context) => const CartScreen(),
      },
    );
  }
}
