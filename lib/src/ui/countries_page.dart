import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

class CountriesPage extends StatefulWidget {
  @override
  _CountriesPageState createState() => _CountriesPageState();
}

class _CountriesPageState extends State<CountriesPage> {
  static const String query = r'''
  query {
    countries {
      code
      name
      emoji
      continent {
        name
      }
    }
  }
  ''';

  @override
  Widget build(BuildContext context) {
    final client = GraphQLProvider.of(context).value;

    return Scaffold(
      appBar: AppBar(title: Text('Countries (GraphQL)')),
      body: FutureBuilder<QueryResult>(
        future: client.query(QueryOptions(document: gql(query))),
        builder: (_, snapshot) {
          if (!snapshot.hasData) return Center(child: CircularProgressIndicator());
          final result = snapshot.data!;
          if (result.hasException) {
            return Center(child: Text('GraphQL error: ${result.exception.toString()}'));
          }
          final List countries = result.data!['countries'] as List;
          return ListView.builder(
            itemCount: countries.length,
            itemBuilder: (_, i) {
              final c = countries[i] as Map<String, dynamic>;
              return ListTile(
                leading: Text(c['emoji'] ?? ''),
                title: Text(c['name'] ?? ''),
                subtitle: Text(c['continent']?['name'] ?? ''),
                trailing: Text(c['code'] ?? ''),
              );
            },
          );
        },
      ),
    );
  }
}
