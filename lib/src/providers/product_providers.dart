import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/rest_client.dart';
import '../repositories/product_repository.dart';
import '../models/product.dart';

// REST base
final restClientProvider = Provider<RestClient>((ref) {
  return RestClient('https://fakestoreapi.com'); // REST API base
});

final productRepositoryProvider = Provider<ProductRepository>((ref) {
  final client = ref.read(restClientProvider);
  return ProductRepository(client);
});

// FutureProvider para lista de productos
final productsFutureProvider = FutureProvider<List<Product>>((ref) async {
  final repo = ref.read(productRepositoryProvider);
  return repo.fetchAll();
});
