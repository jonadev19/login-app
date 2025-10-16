import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_app/src/core/theme/app_colors.dart';
import 'package:login_app/src/core/theme/app_spacing.dart';
import 'package:login_app/src/features/auth/application/login_cubit.dart';
import 'package:login_app/src/features/auth/application/login_state.dart';
import '../widgets/custom_text_form_field.dart';
import '../widgets/login_logo.dart';
import '../widgets/login_button.dart';
import '../widgets/remember_me_checkbox.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginCubit(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Login'),
        ),
        body: BlocListener<LoginCubit, LoginState>(
          // Solo ejecutar listener cuando hay success o error
          listenWhen: (previous, current) {
            return current.isSuccess || current.isError;
          },
          listener: (context, state) {
            if (state.isSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('¡Login exitoso!'),
                  backgroundColor: AppColors.success,
                  duration: Duration(seconds: 2),
                ),
              );
              // TODO: Navegar a la siguiente pantalla
              // Navigator.pushReplacementNamed(context, '/home');

              // Limpiar estado después del éxito
              Future.delayed(const Duration(seconds: 2), () {
                if (context.mounted) {
                  context.read<LoginCubit>().resetState();
                }
              });
            } else if (state.isError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.errorMessage ?? 'Error desconocido'),
                  backgroundColor: AppColors.error,
                  duration: const Duration(seconds: 3),
                ),
              );
            }
          },
          child: const LoginForm(),
        ),
      ),
    );
  }
}

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _emailFocusNode = FocusNode();
  final _passwordFocusNode = FocusNode();
  final _emailRegExp = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w{2,}$');

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }

  void _submitForm() {
    FocusScope.of(context).unfocus();
    if (_formKey.currentState!.validate()) {
      final email = _emailController.text;
      final password = _passwordController.text;
      context.read<LoginCubit>().login(email, password);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Padding(
        padding: AppSpacing.paddingAll,
        child: Column(
          children: [
            const LoginLogo(),
            AppSpacing.verticalMd,
            Form(
              key: _formKey,
              child: BlocBuilder<LoginCubit, LoginState>(
                buildWhen: (previous, current) {
                  return previous.isLoading != current.isLoading;
                },
                builder: (context, state) {
                  final isEnabled = !state.isLoading;

                  return Column(
                    children: [
                      CustomTextFormField(
                        enabled: isEnabled,
                        labelText: 'Email Address',
                        controller: _emailController,
                        focusNode: _emailFocusNode,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        autofillHints: const [AutofillHints.email],
                        prefixIcon: Icons.email_outlined,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'El email es requerido';
                          }
                          if (!_emailRegExp.hasMatch(value)) {
                            return 'Ingresa un email válido (ejemplo@dominio.com)';
                          }
                          return null;
                        },
                        onFieldSubmitted: (_) => _passwordFocusNode.requestFocus(),
                      ),
                      AppSpacing.verticalMd,
                      CustomTextFormField(
                        enabled: isEnabled,
                        labelText: 'Password',
                        controller: _passwordController,
                        focusNode: _passwordFocusNode,
                        textInputAction: TextInputAction.done,
                        autofillHints: const [AutofillHints.password],
                        isPassword: true,
                        prefixIcon: Icons.lock_outlined,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'La contraseña es requerida';
                          }
                          if (value.length < 6) {
                            return 'La contraseña debe tener al menos 6 caracteres';
                          }
                          return null;
                        },
                        onFieldSubmitted: (_) => _submitForm(),
                      ),
                      AppSpacing.verticalMd,
                      const RememberMeCheckbox(),
                      AppSpacing.verticalLg,
                      LoginButton(onPressed: _submitForm),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
