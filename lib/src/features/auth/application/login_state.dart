// In lib/src/features/auth/application/login_state.dart

/// Estados del proceso de login
enum LoginStatus {
  initial,   // Estado inicial, sin acción
  loading,   // Procesando el login
  success,   // Login exitoso
  error,     // Error en el login
}

/// Estado del formulario de login
class LoginState {
  final LoginStatus status;
  final String? email;
  final String? errorMessage;
  final bool isRememberMeChecked;

  const LoginState({
    this.status = LoginStatus.initial,
    this.email,
    this.errorMessage,
    this.isRememberMeChecked = false,
  });

  /// Método copyWith para crear nuevos estados inmutables
  LoginState copyWith({
    LoginStatus? status,
    String? email,
    String? errorMessage,
    bool? isRememberMeChecked,
  }) {
    return LoginState(
      status: status ?? this.status,
      email: email ?? this.email,
      errorMessage: errorMessage ?? this.errorMessage,
      isRememberMeChecked: isRememberMeChecked ?? this.isRememberMeChecked,
    );
  }

  /// Helpers para verificar el estado actual
  bool get isInitial => status == LoginStatus.initial;
  bool get isLoading => status == LoginStatus.loading;
  bool get isSuccess => status == LoginStatus.success;
  bool get isError => status == LoginStatus.error;
}