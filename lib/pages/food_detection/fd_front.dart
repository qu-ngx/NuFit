import 'dart:io';
import 'package:nufit/components/button.dart';
import 'package:nufit/models/food.dart';
import 'package:nufit/models/planner.dart';
import 'package:nufit/pages/dictionary/food_details_page.dart';
import 'package:nufit/pages/food_detection/fd_back.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

class FoodML extends StatefulWidget {
  final bool boolLeading;
  const FoodML({super.key, required this.boolLeading});

  @override
  State<FoodML> createState() => _FoodMLState();
}

class _FoodMLState extends State<FoodML> {
  final imagePicker = ImagePicker();

  FoodDetection? foodDetection;

  Uint8List? image;

  // This widgetList is a children for line 143
  List<Widget> widgetList = [];

  // Replace the according food name widget with a more detailed information one

  void navigateToFoodDetails(String? label) {
    // Access the models of food
    final planner = context.read<Planner>();
    final foodList = planner.foodList;
    int? index = planner.getFoodIndex(label);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FoodDetailsPage(
          food: foodList[index!],
        ),
      ),
    );
  }

}
