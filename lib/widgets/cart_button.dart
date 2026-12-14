import 'package:flutter/material.dart';

import '../screens/cart_screen.dart';
import '../state/cart.dart';

/// AppBar'da sepetteki ürün sayısını rozet ile gösteren buton
class CartButton extends StatelessWidget {
  const CartButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Cart.instance,
      builder: (context, _) {
        final count = Cart.instance.totalCount;
        return IconButton(
          tooltip: 'Sepet',
          onPressed: () => Navigator.pushNamed(context, CartScreen.routeName),
          icon: Badge(
            isLabelVisible: count > 0,
            label: Text('$count'),
            backgroundColor: Theme.of(context).colorScheme.secondary,
            child: const Icon(Icons.shopping_bag_outlined, size: 28),
          ),
        );
      },
    );
  }
}
