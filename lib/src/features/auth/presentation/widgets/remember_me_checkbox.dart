import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_app/src/features/auth/application/login_cubit.dart';
import 'package:login_app/src/features/auth/application/login_state.dart';

/// Widget dedicado para el checkbox "Remember Me"
/// Se reconstruye solo cuando cambia su valor
class RememberMeCheckbox extends StatelessWidget {
  const RememberMeCheckbox({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginCubit, LoginState>(
      buildWhen: (previous, current) {
        return previous.isRememberMeChecked != current.isRememberMeChecked;
      },
      builder: (context, state) {
        return CheckboxListTile(
          title: const Text('Remember Me'),
          value: state.isRememberMeChecked,
          onChanged: (newValue) {
            context.read<LoginCubit>().toggleRememberMe(newValue ?? false);
          },
          controlAffinity: ListTileControlAffinity.leading,
          contentPadding: EdgeInsets.zero,
        );
      },
    );
  }
}
