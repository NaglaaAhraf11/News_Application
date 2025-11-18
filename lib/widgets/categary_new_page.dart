import 'package:flutter/material.dart';

class CategoryNewsPage extends StatelessWidget {
  final String categoryName;

  const CategoryNewsPage({super.key, required this.categoryName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('$categoryName News')),
      body: Center(
        child: Text(
          'Here will show $categoryName news',
          style: const TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
