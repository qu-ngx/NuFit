import 'package:flutter/material.dart';
import 'package:nufit/models/question.dart';

class QuizCard extends StatefulWidget {
  final String category;
  final String title;
  // ignore: prefer_typing_uninitialized_variables

  const QuizCard({
    super.key,
    required this.category,
    required this.title,
  });

  @override
  State<QuizCard> createState() => _QuizCardState();
}

class _QuizCardState extends State<QuizCard> {
}
