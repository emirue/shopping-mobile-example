
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:shopping_mobile/core/theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Navigate to login after animation
    Future.delayed(const Duration(milliseconds: 3000), () {
      if (mounted) context.go('/login');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Background Grid Effect
          Positioned.fill(
            child: GridPaper(
              color: AppTheme.primaryColor.withOpacity(0.1),
              divisions: 2,
              subdivisions: 2,
              interval: 100,
            ),
          ),
          
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Glowing Logo container
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.black,
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.primaryColor.withOpacity(0.6),
                        blurRadius: 40,
                        spreadRadius: 2,
                      ),
                      BoxShadow(
                        color: AppTheme.secondaryColor.withOpacity(0.4),
                        blurRadius: 20,
                        spreadRadius: 10,
                      ),
                    ],
                    border: Border.all(
                      color: Colors.white.withOpacity(0.2),
                      width: 1,
                    ),
                  ),
                  child: Image.asset(
                    'assets/icon/app_icon.png',
                    width: 100,
                    height: 100,
                  ),
                ).animate()
                  .scale(duration: 800.ms, curve: Curves.easeOutBack)
                  .shimmer(duration: 1500.ms, delay: 800.ms),
                
                const SizedBox(height: 48),
                
                // Typing Text Effect
                Text(
                  'SHOPPING FUTURE',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 4,
                  ),
                ).animate().fadeIn(duration: 800.ms, delay: 500.ms).slideY(begin: 0.2),
                
                const SizedBox(height: 16),
                
                // Loading indicator
                SizedBox(
                  width: 200,
                  child: Column(
                    children: [
                      const LinearProgressIndicator(
                        backgroundColor: Colors.white10,
                        color: AppTheme.secondaryColor,
                        minHeight: 2,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'INITIALIZING SYSTEM...',
                        style: TextStyle(
                          color: AppTheme.secondaryColor,
                          fontSize: 10,
                          letterSpacing: 2,
                        ),
                      ).animate(onPlay: (controller) => controller.repeat())
                        .fadeIn(duration: 500.ms)
                        .fadeOut(delay: 500.ms, duration: 500.ms),
                    ],
                  ),
                ).animate().fadeIn(delay: 1000.ms),
              ],
            ),
          ),

          // Version number at bottom
          Positioned(
            bottom: 32,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                'v1.0.0 BETA',
                style: TextStyle(
                  color: Colors.white24,
                  fontSize: 12,
                  letterSpacing: 2,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
