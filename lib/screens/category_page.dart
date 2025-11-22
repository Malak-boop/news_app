import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news_app/screens/HomeScreen.dart';
import 'package:news_app/widgets/category_custom.dart';

class CategoryPage extends StatelessWidget {
  CategoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        centerTitle: true,
        title: Text("cat Page"),
      ),
      body: Center(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CategoryCustom(Category: 'sport'),
            SizedBox(width: 20),
            CategoryCustom(Category: 'business'),
            SizedBox(width: 20),
            CategoryCustom(Category: 'science'),
          ],
        ),
      ),
    );
  }
}
