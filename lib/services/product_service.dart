import '../models/product.dart';

class ProductService {
  // Singleton pattern
  static final ProductService _instance = ProductService._internal();
  factory ProductService() => _instance;
  ProductService._internal();

  final List<Product> _products = [
    Product(
      id: '1',
      name: 'Margherita Pizza',
      description: 'Classic Italian pizza with tomato sauce, mozzarella, and basil',
      price: 299.00,  // ₹299
      imageUrl: 'https://images.unsplash.com/photo-1574071318508-1cdbab80d002',
      category: 'Pizza',
      rating: 4.5,
      reviewCount: 128,
    ),
    Product(
      id: '2',
      name: 'Chicken Burger',
      description: 'Juicy chicken patty with fresh lettuce, tomato, and special sauce',
      price: 199.00,  // ₹199
      imageUrl: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd',
      category: 'Burger',
      rating: 4.3,
      reviewCount: 95,
    ),
    Product(
      id: '3',
      name: 'Caesar Salad',
      description: 'Fresh romaine lettuce, croutons, parmesan cheese with caesar dressing',
      price: 149.00,  // ₹149
      imageUrl: 'https://images.unsplash.com/photo-1546793665-c74683f339c1',
      category: 'Salad',
      rating: 4.2,
      reviewCount: 74,
    ),
    Product(
      id: '4',
      name: 'Sushi Roll',
      description: 'Fresh salmon, avocado, and cucumber wrapped in sushi rice',
      price: 349.00,  // ₹349
      imageUrl: 'https://images.unsplash.com/photo-1579584425555-c3ce17fd4351',
      category: 'Sushi',
      rating: 4.7,
      reviewCount: 156,
    ),
  ];

  // Get all products
  Stream<List<Product>> getProducts() async* {
    yield _products;
  }

  // Get products by category
  Stream<List<Product>> getProductsByCategory(String category) async* {
    if (category == 'All') {
      yield _products;
    } else {
      yield _products.where((product) => product.category == category).toList();
    }
  }
}