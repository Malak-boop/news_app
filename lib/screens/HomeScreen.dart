import 'package:flutter/material.dart';
import 'package:news_app/widgets/custom_list.dart';
import 'package:provider/provider.dart';

import '../providers/user_provider.dart';

class Homescreen extends StatelessWidget {
  String category;

  Homescreen({required this.category});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<UserProvider>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        centerTitle: true,
        title: Text("Home Page"),
      ),
      body: Consumer<UserProvider>(
        builder: (context, value, child) {
          var model = value.news_app_model;
          if (model == null) {
            value.prov(Category: category);
            return Center(child: CircularProgressIndicator());
          }
          else {
            value.prov(Category: category);
            return ListView.builder(
                itemCount: model.articles.length,
                itemBuilder:(context, index) =>CustomList(model: model.articles[index])
            );
          }
        },
      ),
    );
  }
}
