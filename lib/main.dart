import 'package:flutter/material.dart';
import 'package:myapp/cart_provider.dart';
import 'package:myapp/router.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => CartProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: router,
      title: 'Aesthetic Flow',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
      ),
    );
  }
}
