import 'package:flutter/material.dart';

class CountryCard extends StatelessWidget {

  final String name;
  final String capital;
  final String emoji;

  const CountryCard({
    required this.name,
    required this.capital,
    required this.emoji,
  });

  @override
  Widget build(BuildContext context) {

    return Card(
      elevation: 3,
      margin: EdgeInsets.symmetric(vertical: 8, horizontal: 10),

      child: ListTile(
        leading: Text(
          emoji,
          style: TextStyle(fontSize: 28),
        ),
        title: Text(name),
        subtitle: Text(capital),
      ),
    );
  }
}