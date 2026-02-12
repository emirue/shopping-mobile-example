import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:shopping_mobile/core/theme.dart';
import 'package:shopping_mobile/features/auth/login_screen.dart';

import 'package:shopping_mobile/features/cart/screens/cart_screen.dart';
import 'package:shopping_mobile/features/cart/screens/checkout_success_screen.dart';
import 'package:shopping_mobile/features/home/home_screen.dart';
import 'package:shopping_mobile/features/product/model/product.dart';
import 'package:shopping_mobile/features/product/screens/product_detail_screen.dart';
import 'package:shopping_mobile/features/profile/profile_screen.dart';
import 'package:shopping_mobile/features/search/search_screen.dart';
import 'package:shopping_mobile/features/splash/splash_screen.dart';
import 'package:shopping_mobile/features/wishlist/wishlist_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  // Set system UI overlay style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: Colors.transparent,
    ),
  );

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ko')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      child: const ShoppingApp(),
    ),
  );
}

class ShoppingApp extends StatelessWidget {
  const ShoppingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Shopping Future',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark, // Default to dark for futuristic feel
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      routerConfig: _router,
    );
  }
}

final _router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/search',
      builder: (context, state) => const SearchScreen(),
    ),
    GoRoute(
      path: '/wishlist',
      builder: (context, state) => const WishlistScreen(),
    ),
    GoRoute(
      path: '/home',
      name: 'home', // Name for explicit navigation
      builder: (context, state) => const HomeScreen(),
      routes: [
        GoRoute(
          path: 'product',
          builder: (context, state) {
            final product = state.extra as Product;
            return ProductDetailScreen(product: product);
          },
        ),
        GoRoute(
          path: 'cart',
          builder: (context, state) => const CartScreen(),
        ),
        GoRoute(
          path: 'profile',
          builder: (context, state) => const ProfileScreen(),
        ),
        GoRoute(
          path: 'checkout_success',
          builder: (context, state) => const CheckoutSuccessScreen(),
        ),
      ],
    ),
  ],
);
