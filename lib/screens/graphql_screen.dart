import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

class GraphQLScreen extends StatelessWidget {
  GraphQLScreen({super.key});

  final String query = """
  query {
    countries {
      name
      capital
      emoji
    }
  }
  """;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Países (GraphQL API)"),
      ),
      body: Query(
        options: QueryOptions(
          document: gql(query),
        ),
        builder: (result, {fetchMore, refetch}) {
          if (result.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (result.hasException) {
            return Center(child: Text(result.exception.toString()));
          }

          List countries = result.data!["countries"];

          return ListView.builder(
            itemCount: countries.length,
            itemBuilder: (context, index) {
              return Card(
                elevation: 4,
                margin:
                    const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: ListTile(
                  leading: Text(
                    countries[index]["emoji"],
                    style: const TextStyle(fontSize: 28),
                  ),
                  title: Text(
                    countries[index]["name"],
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    countries[index]["capital"] ?? "Sin capital",
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}