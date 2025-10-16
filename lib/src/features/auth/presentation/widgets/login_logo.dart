import 'package:flutter/material.dart';

/// Widget responsivo para mostrar el logo del login
/// Elimina dimensiones fijas y se adapta al tamaño de pantalla
class LoginLogo extends StatelessWidget {
  final String assetPath;
  final double? maxHeight;

  const LoginLogo({
    super.key,
    this.assetPath = 'assets/images/logo_app.png',
    this.maxHeight,
  });

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    // Altura dinámica: 25% de la pantalla o máximo 300px
    // Mínimo 150px para pantallas muy pequeñas
    final height = maxHeight ?? (screenHeight * 0.25).clamp(150.0, 300.0);

    return SizedBox(
      height: height,
      child: Image.asset(
        assetPath,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          // Widget de fallback si no se encuentra la imagen
          return Icon(
            Icons.account_circle,
            size: height * 0.8,
            color: Theme.of(context).colorScheme.primary,
          );
        },
      ),
    );
  }
}
