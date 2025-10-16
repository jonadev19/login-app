import 'package:flutter/material.dart';

/// Espaciados estandarizados de la aplicación
/// Usar estas constantes en lugar de valores hardcoded
class AppSpacing {
  // Prevenir instanciación
  AppSpacing._();

  // Espaciados base (múltiplos de 4 y 8 para consistencia)
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;

  // Widgets de espaciado vertical reutilizables
  static const verticalXs = SizedBox(height: xs);
  static const verticalSm = SizedBox(height: sm);
  static const verticalMd = SizedBox(height: md);
  static const verticalLg = SizedBox(height: lg);
  static const verticalXl = SizedBox(height: xl);
  static const verticalXxl = SizedBox(height: xxl);

  // Widgets de espaciado horizontal reutilizables
  static const horizontalXs = SizedBox(width: xs);
  static const horizontalSm = SizedBox(width: sm);
  static const horizontalMd = SizedBox(width: md);
  static const horizontalLg = SizedBox(width: lg);
  static const horizontalXl = SizedBox(width: xl);

  // Padding comunes predefinidos
  static const paddingAll = EdgeInsets.all(md);
  static const paddingAllSm = EdgeInsets.all(sm);
  static const paddingAllLg = EdgeInsets.all(lg);

  static const paddingHorizontal = EdgeInsets.symmetric(horizontal: md);
  static const paddingHorizontalLg = EdgeInsets.symmetric(horizontal: lg);
  static const paddingHorizontalXl = EdgeInsets.symmetric(horizontal: xl);

  static const paddingVertical = EdgeInsets.symmetric(vertical: md);
  static const paddingVerticalLg = EdgeInsets.symmetric(vertical: lg);

  // Padding específicos útiles
  static const paddingButton = EdgeInsets.symmetric(horizontal: xl, vertical: md);
}
