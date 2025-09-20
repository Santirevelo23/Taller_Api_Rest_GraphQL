import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/cart_provider.dart';

class CartPage extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cart = ref.watch(cartProvider);
    final total = ref.read(cartProvider.notifier).total();

    return Scaffold(
      appBar: AppBar(title: Text('Carrito')),
      body: cart.isEmpty
        ? Center(child: Text('El carrito está vacío'))
        : Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: cart.length,
                itemBuilder: (_, i) => ListTile(
                  title: Text(cart[i].title),
                  subtitle: Text('\$${cart[i].price.toStringAsFixed(2)}'),
                  trailing: IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () => ref.read(cartProvider.notifier).remove(cart[i]),
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Total: \$${total.toStringAsFixed(2)}', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ElevatedButton(
                    onPressed: () {
                      // Aquí podrías enviar POST a /carts o /orders (REST). En este ejemplo hacemos un checkout local.
                      ref.read(cartProvider.notifier).clear();
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Checkout simulado completado')));
                      Navigator.pop(context);
                    },
                    child: Text('Checkout'),
                  ),
                ],
              ),
            ),
          ],
        ),
    );
  }
}
