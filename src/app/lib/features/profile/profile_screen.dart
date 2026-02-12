
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:shopping_mobile/core/theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('ID CARD', style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 2)),
        backgroundColor: Colors.transparent,
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/banners/1.png'), // Use city bg
            fit: BoxFit.cover,
            opacity: 0.2,
          ),
        ),
        child: Center(
          child: GlassContainer(
            margin: const EdgeInsets.symmetric(horizontal: 24),
            padding: const EdgeInsets.all(24),
            opacity: 0.2,
            blur: 20,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppTheme.secondaryColor, width: 2),
                    boxShadow: [
                      BoxShadow(color: AppTheme.secondaryColor.withOpacity(0.5), blurRadius: 20)
                    ]
                  ),
                  child: const CircleAvatar(
                    radius: 50,
                    backgroundImage: NetworkImage('https://i.pravatar.cc/300?img=12'), // Placeholder for now
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'CYBER CITIZEN',
                  style: TextStyle(
                    color: AppTheme.secondaryColor,
                    letterSpacing: 4,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'ALEX_V2.0',
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    shadows: [
                      Shadow(color: AppTheme.primaryColor, blurRadius: 15),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _buildStatRow('CREDITS', '∞', AppTheme.primaryColor),
                const Divider(color: Colors.white24, height: 32),
                _buildStatRow('LEVEL', '99', AppTheme.accentColor),
                const Divider(color: Colors.white24, height: 32),
                _buildStatRow('FACTION', 'NEON RIDERS', AppTheme.secondaryColor),
                
                const SizedBox(height: 32),
                
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () => context.go('/login'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: const BorderSide(color: Colors.white54),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: const Text('LOGOUT SYSTEM'),
                  ),
                )
              ],
            ),
          ).animate().flip(duration: 800.ms, direction: Axis.horizontal),
        ),
      ),
    );
  }

  Widget _buildStatRow(String label, String value, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(color: Colors.white70, letterSpacing: 1.5),
        ),
        Text(
          value,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.bold,
            fontSize: 20,
            shadows: [Shadow(color: color, blurRadius: 10)],
          ),
        ),
      ],
    );
  }
}
