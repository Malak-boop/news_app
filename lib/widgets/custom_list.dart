import 'package:flutter/material.dart';
import 'package:news_app/screens/details_page.dart';
import '../models/user_model.dart';

class CustomList extends StatelessWidget {
  final NewsModel model;
  CustomList({super.key, required this.model});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => DetailsPage(model: model),));
      },
      child: Card(
        margin: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        elevation: 3,
        child: ListTile(
          leading: Image.network(model.Image),
          title: Text(model.title ?? "No Title"),
          subtitle: Text(model.description ?? "No Description"),
        ),
      ),
    );
  }
}
