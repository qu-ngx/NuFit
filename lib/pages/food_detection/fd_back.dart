import 'dart:developer';
import 'dart:io';
import 'package:flutter/services.dart';
import 'package:image/image.dart' as img;
import 'package:tflite_flutter/tflite_flutter.dart';

class FoodDetection {
  static const String _modelPath =
      'assets/models/custom_ssd_mobilenet_v2.tflite';
  static const String _labelPath = 'assets/models/labelmap.txt';

  Interpreter? _interpreter;
  List<String>? _labels;

  FoodDetection() {
    _loadModel();
    _loadLabels();
    log('Done.');
  }

}
