import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/movies_provider.dart';
import 'screens/movies.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => MoviesProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Movies Demo Provider',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MoviesPage(),
    );
  }
}
