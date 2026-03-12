import 'package:flutter/material.dart';

class AppTheme {

  static ThemeData theme = ThemeData(
    primarySwatch: Colors.indigo,
    scaffoldBackgroundColor: Colors.grey[100],
    appBarTheme: AppBarTheme(
      elevation: 0,
      centerTitle: true,
      backgroundColor: Colors.indigo,
    ),
  );

}