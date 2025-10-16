import 'package:flutter/material.dart';

/// Paleta de colores centralizada de la aplicación
/// Usar estas constantes en lugar de colores hardcoded
class AppColors {
  // Prevenir instanciación
  AppColors._();

  // Colores primarios
  static const primary = Color(0xFF2196F3);
  static const secondary = Color(0xFF03DAC6);

  // Colores de estado
  static const success = Color(0xFF4CAF50);
  static const error = Color(0xFFF44336);
  static const warning = Color(0xFFFF9800);
  static const info = Color(0xFF2196F3);

  // Colores de texto
  static const textPrimary = Color(0xFF212121);
  static const textSecondary = Color(0xFF757575);
  static const textHint = Color(0xFF9E9E9E);

  // Colores de fondo
  static const background = Color(0xFFFFFFFF);
  static const surface = Color(0xFFFAFAFA);

  // Colores de borde
  static const border = Color(0xFFE0E0E0);
  static const borderFocused = Color(0xFF2196F3);

  // Colores especiales
  static const white = Color(0xFFFFFFFF);
  static const black = Color(0xFF000000);
}
