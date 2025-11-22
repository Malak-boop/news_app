import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news_app/screens/HomeScreen.dart';

class CategoryCustom extends StatelessWidget {
  String Category;
 CategoryCustom({super.key,required this.Category});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed: (){
      Navigator.push(context, MaterialPageRoute(builder: (context) => Homescreen(category:Category),));
    }, child: Text(Category));
  }
}
