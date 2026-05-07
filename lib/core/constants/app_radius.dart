import 'package:flutter/material.dart';

class AppRadius {
  AppRadius._();

  static const double xs     = 4.0;
  static const double sm     = 8.0;
  static const double md     = 12.0;
  static const double lg     = 16.0;
  static const double xl     = 24.0;
  static const double circle = 100.0;

  static const BorderRadius borderXs     = BorderRadius.all(Radius.circular(xs));
  static const BorderRadius borderSm     = BorderRadius.all(Radius.circular(sm));
  static const BorderRadius borderMd     = BorderRadius.all(Radius.circular(md));
  static const BorderRadius borderLg     = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius borderXl     = BorderRadius.all(Radius.circular(xl));
  static const BorderRadius borderCircle = BorderRadius.all(Radius.circular(circle));

  static const BorderRadius card       = borderLg;
  static const BorderRadius button     = borderMd;
  static const BorderRadius input      = borderMd;
  static const BorderRadius searchBar  = borderCircle;
  static const BorderRadius dialog     = borderXl;
  static const BorderRadius banner     = borderLg;

  static const BorderRadius bottomSheet = BorderRadius.only(
    topLeft:  Radius.circular(xl),
    topRight: Radius.circular(xl),
  );

  static const BorderRadius profileHeader = BorderRadius.only(
    bottomLeft:  Radius.circular(xl),
    bottomRight: Radius.circular(xl),
  );

  static const BorderRadius articleCardImage = BorderRadius.only(
    topLeft:    Radius.circular(md),
    bottomLeft: Radius.circular(md),
  );
}
