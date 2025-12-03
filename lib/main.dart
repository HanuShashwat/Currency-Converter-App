import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:revision/pages/currency_cupertino_page.dart';
import 'package:revision/pages/currency_material_page.dart';

void main() {
  runApp(
    const MyApp()
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CurrencyMaterialPage(),
    );
  }
}

class MyCupertinoApp extends StatelessWidget {
  const MyCupertinoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      debugShowCheckedModeBanner: false,
      home: CurrencyCupertinoPage()
    );
  }
}


