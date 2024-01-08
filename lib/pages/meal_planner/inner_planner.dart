import 'package:nufit/models/food.dart';
import 'package:nufit/models/planner.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class InnerMealPlanner extends StatelessWidget {
  const InnerMealPlanner({super.key});

  // remove from Meal Planner
  void removeFromMealPlanner(Food food, BuildContext context) {
    // get access to meal planner
    final planner = context.read<Planner>();

    // remove from meal planner
    planner.removeFromMealPlanner(food);
  }

}
