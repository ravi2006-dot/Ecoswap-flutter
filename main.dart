import 'package:flutter/material.dart';
import 'home_page.dart';
import 'add_item_page.dart';
import 'swap_list_page.dart';
import 'contact_page.dart';

void main() {
  runApp(EcoSwapApp());
}

class EcoSwapApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EcoSwap',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: HomePage(),
      routes: {
        '/add': (context) => AddItemPage(),
        '/swap': (context) => SwapListPage(),
        '/contact': (context) => ContactPage(),
      },
    );
  }
}