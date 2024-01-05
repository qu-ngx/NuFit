import 'package:nufit/components/button.dart';
import 'package:nufit/models/food.dart';
import 'package:nufit/models/planner.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FoodDetailsPage extends StatefulWidget {
  final Food food;

  const FoodDetailsPage({super.key, required this.food});

  @override
  State<FoodDetailsPage> createState() => _FoodDetailsPageState();
}

class _FoodDetailsPageState extends State<FoodDetailsPage> {
  // quantity here is gram (quantityCount * 100)
  int quantityCount = 0;

  // decrement quantity
  void decrementQuantity() {
    setState(() {
      if (quantityCount > 0) {
        quantityCount--;
      }
    });
  }

  // increment quantity
  void incrementQuantity() {
    setState(() {
      quantityCount++;
    });
  }

  // add to Meal Planner
  void addToMealPlanner() {
    // only add to meal planner when there is actually a thing in a meal planner
    if (quantityCount > 0) {
      // get access to the meal planener
      final planner = context.read<Planner>();

      // add to the meal planner
      planner.addToMealPlanner(widget.food, quantityCount);

      // let user know it was successful
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          content: const Text(
            "Successfully added to your meal planner",
            textAlign: TextAlign.center,
          ),
          actions: [
            //okay button
            IconButton(
                onPressed: () {
                  // Pop once to remove dialog box
                  Navigator.pop(context);

                  // Pop again to go previous screen
                  Navigator.pop(context);
                },
                icon: const Icon(
                  Icons.done,
                  color: Colors.black,
                )),
          ],
        ),
      );
    }
  }

}
