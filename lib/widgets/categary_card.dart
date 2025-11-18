import 'package:flutter/material.dart';
import 'package:newsapp/models/category_model.dart';

class CategaryCard extends StatelessWidget {
  const CategaryCard({super.key, required this.category});
  final CategoryModel category;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(
        right: 8,
      ),
      height: 100,
      width: 150,
      decoration: BoxDecoration(
        image: DecorationImage(
            fit: BoxFit.fill,
            image: AssetImage(
              category.image,
            )),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Text(
          category.categoryName,
          style: const TextStyle(
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
