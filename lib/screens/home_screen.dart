import 'package:flutter/material.dart';
import 'package:flutter_application_2/widgets/category_item.dart';
import 'package:flutter_application_2/model/category_model.dart';

class HomeScreen extends StatelessWidget {
  final List<CategoryModel> categories = [
    CategoryModel(
      name: "Pasta",
      image:"https://images.pexels.com/photos/1438672/pexels-photo-1438672.jpeg",
    ),

    CategoryModel(
      name: "Pizza",
      image: "https://images.pexels.com/photos/825661/pexels-photo-825661.jpeg",
    ),

    CategoryModel(
      name: "Burger",
      image:
          "https://images.pexels.com/photos/1639557/pexels-photo-1639557.jpeg",
    ),

    CategoryModel(
      name: "Salad",
      image:
          "https://images.pexels.com/photos/1640774/pexels-photo-1640774.jpeg",
    ),

    CategoryModel(
      name: "Steak",
      image: "https://images.pexels.com/photos/675951/pexels-photo-675951.jpeg",
    ),
  ];
  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.teal,
        title: Text("meal app"),
      ),
      body: ListView.builder(
        itemBuilder: (context, index) {
          return CategoryItem(
            name: categories[index].name,
            image: categories[index].image,
          );
        },
        itemCount:categories.length ,
      ),
    );
  }
}
