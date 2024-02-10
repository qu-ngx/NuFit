import 'package:nufit/pages/authenticator/auth_page.dart';
import 'package:flutter/material.dart';
import 'package:nufit/pages/intro_pages/intro_page_1.dart';
import 'package:nufit/pages/intro_pages/intro_page_2.dart';
import 'package:nufit/pages/intro_pages/intro_page_3.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  // controller to keep track of which page we're on
  final PageController _controller = PageController();

  // keep track to see if we are on the last page or not
  bool onLastPage = false;

}
