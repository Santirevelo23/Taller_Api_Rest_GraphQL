import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'src/ui/product_list_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializamos cliente GraphQL (Countries API)
  final HttpLink httpLink = HttpLink('https://countries.trevorblades.com/');
  final GraphQLClient gqlClient = GraphQLClient(link: httpLink, cache: GraphQLCache());
  final ValueNotifier<GraphQLClient> notifier = ValueNotifier<GraphQLClient>(gqlClient);

  runApp(
    GraphQLProvider(
      client: notifier,
      child: ProviderScope(child: MyApp()),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Taller REST + GraphQL (Flutter)',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: ProductListPage(),
    );
  }
}
