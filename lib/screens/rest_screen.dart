import 'package:flutter/material.dart';
import '../services/rest_service.dart';
import '../widgets/user_card.dart';

class RestScreen extends StatefulWidget {
  const RestScreen({super.key});

  @override
  State<RestScreen> createState() => _RestScreenState();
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
      appBar: AppBar(
        title: const Text("Usuarios (REST API)"),
      ),
      body: FutureBuilder(
        future: users,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text("Error cargando usuarios"));
          }

          final data = snapshot.data as List;

          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              return UserCard(
                name: data[index]["name"],
                email: data[index]["email"],
              );
            },
          );
        },
      ),
    );
  }
}