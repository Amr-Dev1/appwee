import 'package:flutter/foundation.dart';
import '../models/product.dart';

class FavoritesData extends ChangeNotifier {
  static final FavoritesData _instance = FavoritesData._internal();
  factory FavoritesData() => _instance;
  FavoritesData._internal();

  final List<Product> _favorites = [];

  List<Product> get favorites => _favorites;

  void toggleFavorite(Product product) {
    if (_favorites.any((element) => element.id == product.id)) {
      _favorites.removeWhere((element) => element.id == product.id);
    } else {
      _favorites.add(product);
    }
    notifyListeners();
  }

  bool isFavorite(Product product) {
    return _favorites.any((element) => element.id == product.id);
  }
}

final favoritesData = FavoritesData();
