import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  static const TextStyle h1 = TextStyle(fontSize: 28, fontWeight: FontWeight.bold,    color: AppColors.textPrimary,   letterSpacing: -0.5);
  static const TextStyle h2 = TextStyle(fontSize: 22, fontWeight: FontWeight.bold,    color: AppColors.textPrimary,   letterSpacing: -0.3);
  static const TextStyle h3 = TextStyle(fontSize: 18, fontWeight: FontWeight.w600,    color: AppColors.textPrimary);
  static const TextStyle h4 = TextStyle(fontSize: 16, fontWeight: FontWeight.w600,    color: AppColors.textPrimary);

  static const TextStyle bodyLg = TextStyle(fontSize: 16, fontWeight: FontWeight.normal, color: AppColors.textPrimary);
  static const TextStyle bodyMd = TextStyle(fontSize: 14, fontWeight: FontWeight.normal, color: AppColors.textPrimary);
  static const TextStyle bodySm = TextStyle(fontSize: 12, fontWeight: FontWeight.normal, color: AppColors.textSecondary);

  static const TextStyle labelLg = TextStyle(fontSize: 14, fontWeight: FontWeight.w600,  color: AppColors.textPrimary,   letterSpacing: 0.2);
  static const TextStyle labelSm = TextStyle(fontSize: 11, fontWeight: FontWeight.w500,  color: AppColors.textSecondary);

  static const TextStyle caption     = TextStyle(fontSize: 11, fontWeight: FontWeight.normal, color: AppColors.textSecondary, letterSpacing: 0.1);
  static const TextStyle button      = TextStyle(fontSize: 16, fontWeight: FontWeight.w600,   color: AppColors.textOnPrimary, letterSpacing: 0.3);
  static const TextStyle hint        = TextStyle(fontSize: 14, fontWeight: FontWeight.normal, color: AppColors.textHint);
  static const TextStyle onPrimary   = TextStyle(fontSize: 14, fontWeight: FontWeight.normal, color: AppColors.textOnPrimary);
  static const TextStyle destructive = TextStyle(fontSize: 16, fontWeight: FontWeight.normal, color: AppColors.logoutRed);
}
