import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../providers/product_providers.dart';
import '../providers/cart_provider.dart';
import 'cart_page.dart';
import 'countries_page.dart';

class ProductListPage extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productsAsync = ref.watch(productsFutureProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text('Productos (REST)'),
        actions: [
          IconButton(
            icon: Icon(Icons.public),
            tooltip: 'Ejemplo GraphQL',
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => CountriesPage())),
          ),
          IconButton(
            icon: Icon(Icons.shopping_cart),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => CartPage())),
          ),
        ],
      ),
      body: productsAsync.when(
        data: (list) => ListView.builder(
          itemCount: list.length,
          itemBuilder: (_, i) {
            final p = list[i];
            return ListTile(
              leading: SizedBox(width: 56, child: CachedNetworkImage(imageUrl: p.image, placeholder: (_, __) => CircularProgressIndicator())),
              title: Text(p.title, maxLines: 1, overflow: TextOverflow.ellipsis),
              subtitle: Text('\$${p.price.toStringAsFixed(2)}'),
              trailing: IconButton(
                icon: Icon(Icons.add_shopping_cart),
                onPressed: () {
                  ref.read(cartProvider.notifier).add(p);
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Añadido al carrito')));
                },
              ),
            );
          },
        ),
        loading: () => Center(child: CircularProgressIndicator()),
        error: (e, st) => Center(child: Text('Error: $e')),
      ),
    );
  }
}
