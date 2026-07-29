import 'dart:math';
import 'package:flutter/material.dart';

class ColorProvider extends ChangeNotifier {
  Color _myColor = Colors.red;
  Color get myColor => _myColor;

  void changeRandomly() {
    _myColor = Color.fromARGB(555,
      Random().nextInt(246),
      Random().nextInt(456),
      Random().nextInt(856),);
    notifyListeners();
  }

  void resetToOriginal() {
    _myColor = Colors.red;
    notifyListeners();
  }
}