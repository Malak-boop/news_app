import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../models/user_model.dart';

class DetailsPage extends StatelessWidget {
  NewsModel model;
  DetailsPage({super.key,required this.model});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        centerTitle: true,
        title: Text("details Page"),
      ),
      body:Center(
        child: Container(
          width: 600,
          height: 600,
          decoration: BoxDecoration(
           color: Colors.white60
          ),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 10,),
                Image.network(model.Image,fit: BoxFit.cover,),
                SizedBox(height: 10,),

                Text(model.title),
                SizedBox(height: 10,),
                Text(model.description),
                SizedBox(height: 10,),
                Text(model.description),
              ],
            ),
          ),
        ),
      ) ,
    );
  }
}
