
import 'package:carousel_slider/carousel_slider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:shopping_mobile/core/theme.dart';
import 'package:shopping_mobile/features/home/widgets/product_card.dart';
import 'package:shopping_mobile/features/product/data/mock_data.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true, // For transparency
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppTheme.primaryColor, width: 1),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.primaryColor.withOpacity(0.5),
                    blurRadius: 12,
                  )
                ],
              ),
              child: const Icon(Icons.shopping_bag_outlined, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 12),
            Text(
              'Shopping Future', // Hardcoded for style or use tr('app_title')
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.white,
                shadows: [
                  Shadow(color: AppTheme.primaryColor, blurRadius: 10),
                ],
              ),
            ).animate().shimmer(duration: 2000.ms, color: AppTheme.secondaryColor),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () => context.push('/search'),
          ),
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart_outlined, color: Colors.white),
                onPressed: () => context.go('/cart'),
              ),
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    color: AppTheme.accentColor,
                    shape: BoxShape.circle,
                  ),
                  constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                  child: const Text('2',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 10, color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF0F172A),
              Color(0xFF1E293B),
              Color(0xFF000000),
            ],
          ),
        ),
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              const SliverToBoxAdapter(child: SizedBox(height: 16)),
              
              // Banners
              SliverToBoxAdapter(
                child: CarouselSlider(
                  options: CarouselOptions(
                    height: 180.0,
                    autoPlay: true,
                    enlargeCenterPage: true,
                    aspectRatio: 16 / 9,
                    viewportFraction: 0.85,
                    autoPlayCurve: Curves.fastOutSlowIn,
                  ),
                  items: [
                    'assets/images/banners/1.png',
                    'assets/images/banners/2.png',
                    'assets/images/banners/3.png',
                  ].map((assetPath) {
                    return Builder(
                      builder: (BuildContext context) {
                        return Container(
                          width: MediaQuery.of(context).size.width,
                          margin: const EdgeInsets.symmetric(horizontal: 5.0),
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(16),
                                child: Image.asset(
                                  assetPath,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  gradient: LinearGradient(
                                    begin: Alignment.bottomCenter,
                                    end: Alignment.topCenter,
                                    colors: [
                                      Colors.black.withOpacity(0.8),
                                      Colors.transparent,
                                    ],
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 20,
                                left: 20,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'FUTURE SALE',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                        shadows: [Shadow(color: AppTheme.primaryColor, blurRadius: 10)],
                                      ),
                                    ),
                                    Text(
                                      'Get 50% off on all implants',
                                      style: TextStyle(
                                        color: Colors.white70,
                                        fontSize: 14,
                                        shadows: [Shadow(color: Colors.black, blurRadius: 5)],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ).animate().fadeIn(duration: 600.ms);
                      },
                    );
                  }).toList(),
                ),
              ),

              const SliverToBoxAdapter(child: SizedBox(height: 24)),

              // Categories
              SliverToBoxAdapter(
                 child: SizedBox(
                   height: 50,
                   child: ListView.separated(
                     padding: const EdgeInsets.symmetric(horizontal: 16),
                     scrollDirection: Axis.horizontal,
                     itemCount: mockCategories.length,
                     separatorBuilder: (_, __) => const SizedBox(width: 12),
                     itemBuilder: (context, index) {
                       final isSelected = index == 0;
                       
                       // Map category names to icons
                       String? iconAsset;
                       if (mockCategories[index] == 'Implants') iconAsset = 'assets/images/categories/implants.png';
                       if (mockCategories[index] == 'Fashion') iconAsset = 'assets/images/categories/fashion.png';
                       if (mockCategories[index] == 'Gadgets') iconAsset = 'assets/images/categories/gadgets.png';
                       
                       return Container(
                         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                         decoration: BoxDecoration(
                           color: isSelected ? AppTheme.primaryColor : Colors.white.withOpacity(0.05),
                           borderRadius: BorderRadius.circular(25),
                           border: Border.all(
                             color: isSelected ? AppTheme.primaryColor : Colors.white.withOpacity(0.1),
                           ),
                           boxShadow: isSelected ? [
                             BoxShadow(color: AppTheme.primaryColor.withOpacity(0.4), blurRadius: 8),
                           ] : [],
                         ),
                         alignment: Alignment.center,
                         child: Row(
                           children: [
                             if (iconAsset != null) ...[
                               Image.asset(iconAsset, width: 24, height: 24),
                               const SizedBox(width: 8),
                             ],
                             Text(
                               mockCategories[index],
                               style: TextStyle(
                                 color: isSelected ? Colors.white : Colors.white70,
                                 fontWeight: FontWeight.bold,
                               ),
                             ),
                           ],
                         ),
                       ).animate().scale(delay: Duration(milliseconds: 50 * index));
                     },
                   ),
                 ),
              ),

              const SliverToBoxAdapter(child: SizedBox(height: 24)),

              // Section Title
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                sliver: SliverToBoxAdapter(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Popular Products',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          'View All',
                          style: TextStyle(color: AppTheme.primaryColor),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SliverToBoxAdapter(child: SizedBox(height: 16)),

              // Product Grid
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.7,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final product = mockProducts[index % mockProducts.length];
                      return ProductCard(
                        product: product,
                        onTap: () => context.go('/product', extra: product),
                      );
                    },
                    childCount: mockProducts.length,
                  ),
                ),
              ),
              
              const SliverToBoxAdapter(child: SizedBox(height: 100)), // Bottom spacing
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppTheme.darkBackground.withOpacity(0.8),
          border: Border(top: BorderSide(color: Colors.white.withOpacity(0.1))),
        ),
        child: ClipRRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: BottomNavigationBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              type: BottomNavigationBarType.fixed,
              selectedItemColor: AppTheme.secondaryColor,
              unselectedItemColor: Colors.grey,
              selectedLabelStyle: TextStyle(fontWeight: FontWeight.bold),
              onTap: (index) {
                if (index == 3) {
                  context.push('/profile');
                } else if (index == 2) {
                  context.push('/wishlist');
                } else if (index == 0) {
                  // Already on home
                } else {
                  // Other tabs not implemented
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Future module not yet installed.")));
                }
              },
              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
                BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: 'Catalog'),
                BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Wishlist'),
                BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
