import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductProvider with ChangeNotifier {
  List<Product> _allProducts = [];
  List<Product> get products => _allProducts;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  final int _itemsPerPage = 10;
  int _currentPage = 0;
  bool _hasMore = true;

  void initProducts() {
    _allProducts = [];
    _currentPage = 0;
    _hasMore = true;
    loadMoreProducts();
  }

  Future<void> loadMoreProducts() async {
    if (_isLoading || !_hasMore) return;

    _isLoading = true;
    notifyListeners();

    // Simular delay de red
    await Future.delayed(const Duration(milliseconds: 500));

    // Generar productos mock
    final newProducts = List.generate(
      _itemsPerPage,
          (index) => Product.fromMock(_currentPage * _itemsPerPage + index + 1),
    );

    _allProducts.addAll(newProducts);
    _currentPage++;

    // Simular fin de datos después de 5 páginas
    if (_currentPage >= 5) {
      _hasMore = false;
    }

    _isLoading = false;
    notifyListeners();
  }
}