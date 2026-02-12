
import 'package:shopping_mobile/features/product/model/product.dart';

final List<Product> mockProducts = [
  const Product(
    id: '1',
    name: 'Neural Interface V4',
    description: 'Connect directly to the grid with zero latency. Includes 5TB cloud storage.',
    price: 1250000,
    imageUrl: 'https://images.unsplash.com/photo-1550751827-4bd374c3f58b?w=800',
    category: 'Implants',
    isNew: true,
  ),
  const Product(
    id: '2',
    name: 'Cyberpunk Jacket',
    description: 'Reactive LED fibers change color based on your mood. Waterproof and bullet resistant.',
    price: 350000,
    imageUrl: 'https://images.unsplash.com/photo-1559563458-527698bf5295?w=800',
    category: 'Fashion',
    rating: 4.8,
  ),
  const Product(
    id: '3',
    name: 'Hover Drone X1',
    description: 'Personal assistant drone with 8K camera and stealth mode.',
    price: 890000,
    imageUrl: 'https://images.unsplash.com/photo-1473968512647-3e447244af8f?w=800',
    category: 'Gadgets',
  ),
  const Product(
    id: '4',
    name: 'Quantum Data Chip',
    description: 'Store the entire internet in your pocket. 1PB capacity.',
    price: 2500000,
    imageUrl: 'https://images.unsplash.com/photo-1518770660439-4636190af475?w=800',
    category: 'Hardware',
    isNew: true,
    rating: 5.0,
  ),
  const Product(
    id: '5',
    name: 'Neon Sneakers',
    description: 'Self-lacing, anti-gravity soles for maximum comfort in zero-g environments.',
    price: 210000,
    imageUrl: 'https://images.unsplash.com/photo-1549298916-b41d501d3772?w=800',
    category: 'Fashion',
  ),
  const Product(
    id: '6',
    name: 'Holographic Display',
    description: '3D projection without glasses. Perfect for gaming and design.',
    price: 4500000,
    imageUrl: 'https://images.unsplash.com/photo-1614728853913-1e22ba3e7d42?w=800',
    category: 'Hardware',
  ),
];

final List<String> mockCategories = [
  'All',
  'Implants',
  'Fashion',
  'Gadgets',
  'Hardware',
  'Software',
];
