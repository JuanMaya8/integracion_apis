import 'package:flutter/material.dart';
import 'rest_screen.dart';
import 'graphql_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Caso de estudio"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            ElevatedButton(
              child: Text("Ver API REST"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => RestScreen(),
                  ),
                );
              },
            ),

            SizedBox(height: 20),

            ElevatedButton(
              child: Text("Ver API GraphQL"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => GraphQLScreen(),
                  ),
                );
              },
            ),

          ],
        ),
      ),
    );
  }
}