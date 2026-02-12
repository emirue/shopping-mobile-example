
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:shopping_mobile/core/theme.dart';
import 'package:shopping_mobile/features/product/model/product.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock cart items for demo
    final cartItems = [
      (product: const Product(
        id: '1',
        name: 'Neural Interface V4',
        description: '...',
        price: 1250000,
        imageUrl: 'https://images.unsplash.com/photo-1550751827-4bd374c3f58b?w=800',
        category: 'Implants',
      ), quantity: 1),
      (product: const Product(
        id: '5',
        name: 'Neon Sneakers',
        description: '...',
        price: 210000,
        imageUrl: 'https://images.unsplash.com/photo-1549298916-b41d501d3772?w=800',
        category: 'Fashion',
      ), quantity: 2),
    ];

    double total = cartItems.fold(0, (sum, item) => sum + (item.product.price * item.quantity));

    return Scaffold(
      appBar: AppBar(
        title: Text('My Cart', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/home'),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cartItems.length,
              padding: const EdgeInsets.all(16),
              itemBuilder: (context, index) {
                final item = cartItems[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: GlassContainer(
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            item.product.imageUrl,
                            width: 80,
                            height: 80,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(item.product.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                              const SizedBox(height: 4),
                              Text('₩${item.product.price.toStringAsFixed(0)}', style: const TextStyle(color: AppTheme.primaryColor)),
                            ],
                          ),
                        ),
                        Column(
                          children: [
                            IconButton(onPressed: () {}, icon: const Icon(Icons.add_circle_outline, size: 20)),
                            Text('${item.quantity}', style: const TextStyle(fontWeight: FontWeight.bold)),
                            IconButton(onPressed: () {}, icon: const Icon(Icons.remove_circle_outline, size: 20)),
                          ],
                        )
                      ],
                    ),
                  ).animate().slideX(delay: Duration(milliseconds: 100 * index)),
                );
              },
            ),
          ),
          GlassContainer(
            color: AppTheme.cardColor,
            opacity: 0.9,
            padding: const EdgeInsets.all(24),
            margin: EdgeInsets.zero,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Total:', style: TextStyle(fontSize: 18, color: Colors.grey)),
                    Text('₩${total.toStringAsFixed(0)}', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
                  ],
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => context.go('/home/checkout_success'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      backgroundColor: AppTheme.primaryColor,
                    ),
                    child: const Text('CHECKOUT', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ).animate().slideY(begin: 1.0, end: 0.0),
        ],
      ),
    );
  }
}
