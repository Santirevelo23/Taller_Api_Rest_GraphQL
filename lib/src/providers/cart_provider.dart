import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/product.dart';

class CartNotifier extends StateNotifier<List<Product>> {
  CartNotifier(): super([]);

  void add(Product p) => state = [...state, p];
  void remove(Product p) => state = state.where((x) => x.id != p.id).toList();
  void clear() => state = [];
  double total() => state.fold(0.0, (sum, item) => sum + item.price);
}

final cartProvider = StateNotifierProvider<CartNotifier, List<Product>>((ref) => CartNotifier());
