import 'package:flutter/material.dart';

class AppPaddings {
  AppPaddings._();

  static const double xs  = 4.0;
  static const double sm  = 8.0;
  static const double md  = 16.0;
  static const double lg  = 24.0;
  static const double xl  = 32.0;
  static const double xxl = 48.0;

  static const double screenH = 20.0;
  static const double screenV = 16.0;

  static const EdgeInsets screen = EdgeInsets.symmetric(
    horizontal: screenH,
    vertical: screenV,
  );

  static const EdgeInsets screenHOnly = EdgeInsets.symmetric(
    horizontal: screenH,
  );

  static const EdgeInsets card        = EdgeInsets.all(md);
  static const EdgeInsets cardSm      = EdgeInsets.all(sm);

  static const EdgeInsets button      = EdgeInsets.symmetric(horizontal: lg, vertical: md);
  static const EdgeInsets buttonSm    = EdgeInsets.symmetric(horizontal: md, vertical: xs);

  static const EdgeInsets input       = EdgeInsets.symmetric(horizontal: md, vertical: sm);

  static const EdgeInsets listTile    = EdgeInsets.symmetric(vertical: md);

  static const EdgeInsets dialog      = EdgeInsets.all(xl);

  static const EdgeInsets profileHeader = EdgeInsets.only(
    top: xl, bottom: xl, left: screenH, right: screenH,
  );
}
