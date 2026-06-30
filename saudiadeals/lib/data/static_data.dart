import '../models/product.dart';

class StaticData {
  static final List<String> categories = [
    'Electronics',
    'Fashion',
    'Beauty',
    'Grocery',
    'Appliances',
  ];

  static final List<Product> products = [
    Product(
      id: '1',
      title: 'Sony Alpha a7 III Camera',
      description: 'Full-frame mirrorless interchangeable lens camera with 28-70mm lens.',
      category: 'Electronics',
      imageUrl: 'https://images.unsplash.com/photo-1516035069371-29a1b244cc32?ixlib=rb-4.0.3&auto=format&fit=crop&w=700&q=80',
      oldPrice: 7500.0,
      currentPrice: 6200.0,
      rating: 4.8,
      isDeal: true,
    ),
    Product(
      id: '2',
      title: 'Apple MacBook Air M2',
      description: 'Supercharged by M2 chip, 13.6-inch Liquid Retina display, 8GB RAM, 256GB SSD.',
      category: 'Electronics',
      imageUrl: 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?ixlib=rb-4.0.3&auto=format&fit=crop&w=700&q=80',
      oldPrice: 4899.0,
      currentPrice: 4399.0,
      rating: 4.9,
      isDeal: true,
    ),
    Product(
      id: '3',
      title: 'Minimalist White Sneakers',
      description: 'Premium leather classic white sneakers for everyday casual wear.',
      category: 'Fashion',
      imageUrl: 'https://images.unsplash.com/photo-1549298916-b41d501d3772?ixlib=rb-4.0.3&auto=format&fit=crop&w=700&q=80',
      oldPrice: 350.0,
      currentPrice: 199.0,
      rating: 4.5,
      isDeal: true,
    ),
    Product(
      id: '4',
      title: 'Luxury Men\'s Watch',
      description: 'Automatic movement with stainless steel band and sapphire crystal.',
      category: 'Fashion',
      imageUrl: 'https://images.unsplash.com/photo-1524592094714-0f0654e20314?ixlib=rb-4.0.3&auto=format&fit=crop&w=700&q=80',
      oldPrice: 1200.0,
      currentPrice: 850.0,
      rating: 4.7,
      isDeal: true,
    ),
    Product(
      id: '5',
      title: 'Hydrating Face Serum',
      description: 'Vitamin C and Hyaluronic acid serum for glowing, healthy skin.',
      category: 'Beauty',
      imageUrl: 'https://images.unsplash.com/photo-1620916566398-39f1143ab7be?ixlib=rb-4.0.3&auto=format&fit=crop&w=700&q=80',
      oldPrice: 150.0,
      currentPrice: 95.0,
      rating: 4.6,
      isDeal: false,
    ),
    Product(
      id: '6',
      title: 'Organic Perfume Set',
      description: 'Set of 3 mini natural floral fragrances for elegant occasions.',
      category: 'Beauty',
      imageUrl: 'https://images.unsplash.com/photo-1594035910387-fea47794261f?ixlib=rb-4.0.3&auto=format&fit=crop&w=700&q=80',
      oldPrice: 450.0,
      currentPrice: 320.0,
      rating: 4.8,
      isDeal: true,
    ),
    Product(
      id: '7',
      title: 'Fresh Organic Avocados',
      description: 'Pack of 4 fresh organic avocados locally sourced.',
      category: 'Grocery',
      imageUrl: 'https://images.unsplash.com/photo-1523049673857-eb18f1d7b578?ixlib=rb-4.0.3&auto=format&fit=crop&w=700&q=80',
      oldPrice: 45.0,
      currentPrice: 35.0,
      rating: 4.2,
      isDeal: false,
    ),
    Product(
      id: '8',
      title: 'Premium Coffee Beans',
      description: '1kg bag of medium roast arabica coffee beans, rich flavor.',
      category: 'Grocery',
      imageUrl: 'https://images.unsplash.com/photo-1559525839-b184a4d698c7?ixlib=rb-4.0.3&auto=format&fit=crop&w=700&q=80',
      oldPrice: 120.0,
      currentPrice: 85.0,
      rating: 4.9,
      isDeal: true,
    ),
    Product(
      id: '9',
      title: 'Smart Espresso Machine',
      description: 'Automatic espresso machine with built-in grinder and milk frother.',
      category: 'Appliances',
      imageUrl: 'https://images.unsplash.com/photo-1517668808822-9ebb02f2a0e6?ixlib=rb-4.0.3&auto=format&fit=crop&w=700&q=80',
      oldPrice: 2500.0,
      currentPrice: 1999.0,
      rating: 4.7,
      isDeal: true,
    ),
    Product(
      id: '10',
      title: 'Robot Vacuum Cleaner',
      description: 'Smart navigation, strong suction, self-charging robotic vacuum.',
      category: 'Appliances',
      imageUrl: 'https://images.unsplash.com/photo-1589939705384-5185137a7f0f?ixlib=rb-4.0.3&auto=format&fit=crop&w=700&q=80',
      oldPrice: 1800.0,
      currentPrice: 1250.0,
      rating: 4.6,
      isDeal: true,
    ),
  ];

  static List<Product> getDealProducts() {
    return products.where((element) => element.isDeal).toList();
  }

  static List<Product> getProductsByCategory(String category) {
    return products.where((element) => element.category == category).toList();
  }
}
