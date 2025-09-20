import 'package:dio/dio.dart';
import '../models/product.dart';
import '../core/rest_client.dart';

class ProductRepository {
  final RestClient client;
  ProductRepository(this.client);

  Future<List<Product>> fetchAll() async {
    final Response resp = await client.get('/products');
    if (resp.statusCode == 200) {
      final List data = resp.data as List;
      return data.map((e) => Product.fromJson(e as Map<String, dynamic>)).toList();
    } else {
      throw Exception('Error fetching products: ${resp.statusCode}');
    }
  }

  Future<Product> fetchById(int id) async {
    final Response resp = await client.get('/products/$id');
    if (resp.statusCode == 200) {
      return Product.fromJson(resp.data as Map<String, dynamic>);
    } else {
      throw Exception('Error fetching product $id');
    }
  }
}
