import 'package:flutter/material.dart';

class TipCard extends StatelessWidget {
  final String imgPath;
  final String firstFirst;
  // ignore: prefer_typing_uninitialized_variables
  final firstFirstColor;
  // ignore: prefer_typing_uninitialized_variables
  final secondFirstColor;
  final String secondFirst;
  // ignore: prefer_typing_uninitialized_variables
  final bottomColor;
  final String bottomLine;

  const TipCard({
    super.key,
    required this.imgPath,
    required this.firstFirst,
    required this.firstFirstColor,
    required this.secondFirst,
    required this.secondFirstColor,
    required this.bottomLine,
    required this.bottomColor,
  });

}
