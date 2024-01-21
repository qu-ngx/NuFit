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

  Widget foodInfoDropDown(String label, String name, double calories,
      double fat, double fibers, double carbs, double proteins) {
    return Expanded(
      child: Container(
        height: 515,
        color: Colors.transparent,
        child: Expanded(
          child: Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              title: Text(
                'Food detected: $name',
                style: const TextStyle(
                    fontWeight: FontWeight.bold, color: Colors.red),
              ),
              children: <Widget>[
                ListTile(
                    iconColor: Colors.grey,
                    title: Text(
                      "Cal: $calories Fat: $fat Fib: $fibers Carb: $carbs Prot: $proteins",
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 15),
                    )),
                const SizedBox(
                  height: 280,
                ),
                Container(
                  padding: const EdgeInsets.only(
                      top: 30, left: 55, right: 55, bottom: 22),
                  child: Column(
                    children: [
                      MyButton(
                          text: "Check in Foodpedia",
                          onTap: () {
                            navigateToFoodDetails(label);
                          }),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    foodDetection = FoodDetection();
  }

}
