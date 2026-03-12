import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

class GraphQLScreen extends StatelessWidget {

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
        title: Text("Países (GraphQL API)"),
      ),
      body: Query(
        options: QueryOptions(
          document: gql(query),
        ),
        builder: (result, {fetchMore, refetch}) {

          if (result.isLoading) {
            return Center(child: CircularProgressIndicator());
          }

          if (result.hasException) {
            return Center(child: Text(result.exception.toString()));
          }

          List countries = result.data!["countries"];

          return ListView.builder(
            itemCount: countries.length,
            itemBuilder: (context, index) {

              return ListTile(
                leading: Text(
                  countries[index]["emoji"],
                  style: TextStyle(fontSize: 24),
                ),
                title: Text(countries[index]["name"]),
                subtitle: Text(
                  countries[index]["capital"] ?? "Sin capital",
                ),
              );

            },
          );

        },
      ),
    );
  }
}