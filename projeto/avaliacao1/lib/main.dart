import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:avaliacao1/home_page.dart';
import 'package:avaliacao1/carrinho.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => Carrinho(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'S&M Hotel',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomePage(),
    );
  }
}