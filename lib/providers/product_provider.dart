import 'package:flutter/foundation.dart';
import '../models/product.dart';
import '../services/product_service.dart';

class ProductProvider with ChangeNotifier {
  final ProductService _productService = ProductService();
  List<Product> _items = [];
  String _selectedCategory = '';
  bool _isLoading = false;
  String? _error;

  List<Product> get items => [..._items];
  bool get isLoading => _isLoading;
  String? get error => _error;
  String get selectedCategory => _selectedCategory;

  final List<String> categories = [
    'All',
    'Pizza',
    'Burger',
    'Sushi',
    'Salad',
    'Dessert',
    'Drinks'
  ];

  void selectCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  Stream<List<Product>> getProducts() {
    if (_selectedCategory.isEmpty || _selectedCategory == 'All') {
      return _productService.getProducts();
    } else {
      return _productService.getProductsByCategory(_selectedCategory);
    }
  }
}