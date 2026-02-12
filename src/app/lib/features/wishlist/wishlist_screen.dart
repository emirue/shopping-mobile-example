
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:shopping_mobile/core/theme.dart';
import 'package:shopping_mobile/features/home/widgets/product_card.dart';
import 'package:shopping_mobile/features/product/data/mock_data.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock wishlist items (just picking a few for demo)
    final wishlistItems = [mockProducts[0], mockProducts[2], mockProducts[5]];

    return Scaffold(
      backgroundColor: AppTheme.darkBackground,
      appBar: AppBar(
        title: const Text('SAVED ASSETS', style: TextStyle(letterSpacing: 2)),
        backgroundColor: Colors.transparent,
        centerTitle: true,
      ),
      body: wishlistItems.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.favorite_border, size: 60, color: Colors.white24),
                  SizedBox(height: 16),
                  Text('MEMORY BANK EMPTY', style: TextStyle(color: Colors.white54, letterSpacing: 2)),
                ],
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.7,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
              ),
              itemCount: wishlistItems.length,
              itemBuilder: (context, index) {
                final product = wishlistItems[index];
                return ProductCard(
                  product: product,
                  onTap: () => context.push('/product', extra: product),
                ).animate().slideY(begin: 0.2, delay: Duration(milliseconds: 100 * index));
              },
            ),
    );
  }
}
