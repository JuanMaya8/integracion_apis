import 'package:flutter/material.dart';
import '../services/rest_service.dart';

class RestScreen extends StatefulWidget {
  const RestScreen({super.key});

  @override
  _RestScreenState createState() => _RestScreenState();
}

class _RestScreenState extends State<RestScreen> {

  late Future<List<dynamic>> users;

  @override
  void initState() {
    super.initState();
    users = RestService.getUsers();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: Text("Usuarios (REST API)")),

      body: FutureBuilder(
        future: users,
        builder: (context, snapshot) {

          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text("Error"));
          }

          final data = snapshot.data as List;

          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {

              return ListTile(
                title: Text(data[index]["name"]),
                subtitle: Text(data[index]["email"]),
              );

            },
          );

        },
      ),
    );
  }
}