// In lib/src/features/auth/application/login_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(const LoginState());

  /// Gestiona el checkbox "Remember Me"
  void toggleRememberMe(bool newValue) {
    emit(state.copyWith(isRememberMeChecked: newValue));
  }

  /// Procesa el login con email y password
  Future<void> login(String email, String password) async {
    // 1. Emitir estado de carga
    emit(state.copyWith(
      status: LoginStatus.loading,
      email: email,
      errorMessage: null,
    ));

    try {
      // 2. Simular llamada a API/servicio de autenticación
      // TODO: Reemplazar con tu servicio real de autenticación
      await _simulateAuthentication(email, password);

      // 3. Si la autenticación es exitosa
      emit(state.copyWith(
        status: LoginStatus.success,
        email: email,
        errorMessage: null,
      ));
    } catch (e) {
      // 4. Si hay un error
      emit(state.copyWith(
        status: LoginStatus.error,
        errorMessage: e.toString(),
      ));
    }
  }

  /// Simula un proceso de autenticación (reemplazar con servicio real)
  Future<void> _simulateAuthentication(String email, String password) async {
    // Simular delay de red
    await Future.delayed(const Duration(seconds: 2));

    // Simulación de lógica de validación
    // TODO: Reemplazar con llamada real a tu backend/Firebase/etc.
    if (email == 'test@example.com' && password == 'password123') {
      // Login exitoso
      return;
    } else if (email.isEmpty || password.isEmpty) {
      throw Exception('Email y contraseña son requeridos');
    } else {
      throw Exception('Email o contraseña incorrectos');
    }
  }

  /// Resetea el estado del login (útil para limpiar errores)
  void resetState() {
    emit(const LoginState());
  }

  /// Limpia solo el mensaje de error (mantiene otros datos)
  void clearError() {
    emit(state.copyWith(
      status: LoginStatus.initial,
      errorMessage: null,
    ));
  }
}