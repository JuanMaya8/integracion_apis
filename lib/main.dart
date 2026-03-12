import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'screens/home_screen.dart';
import 'services/graphql_service.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    return GraphQLProvider(
      client: GraphQLService.client,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'REST vs GraphQL',
        home: HomeScreen(),
      ),
    );

  }
}