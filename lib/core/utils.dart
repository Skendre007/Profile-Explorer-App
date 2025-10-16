import 'package:flutter/material.dart';

extension BuildContextX on BuildContext {
   bool isSmallWidth() => MediaQuery.of(this).size.width < 600;
}
