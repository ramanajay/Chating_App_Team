import 'package:flutter/material.dart';

import '../../../core/base/base_view.dart';
import '../../../core/base/view_state.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/validators.dart';
import '../../../widgets/app_textfield.dart';
import '../../../widgets/primary_button.dart';
import '../viewmodel/auth_viewmodel.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<AuthViewModel>(
      viewModel: AuthViewModel(),
      onModelReady: (vm) => vm.init(),
      builder: (context, vm, _) {
        return Scaffold(
          appBar: AppBar(
            title: const Text(AppStrings.login),
          ),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: vm.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // 📧 Email
                  AppTextField(
                    hintText: AppStrings.enterEmail,
                    keyboardType: TextInputType.emailAddress,
                    validator: Validators.email,
                    onChanged: vm.setEmail,
                    prefixIcon: const Icon(Icons.email),
                  ),
                  const SizedBox(height: 16),

                  // 🔐 Password
                  AppTextField(
                    hintText: AppStrings.enterPassword,
                    obscureText: true,
                    validator: Validators.password,
                    onChanged: vm.setPassword,
                    prefixIcon: const Icon(Icons.lock),
                  ),
                  const SizedBox(height: 24),

                  // 🔘 Login button
                  PrimaryButton(
                    text: AppStrings.login,
                    isLoading: vm.state == ViewState.loading,
                    onPressed: () async {
                      final success = await vm.login();
                      if (success && context.mounted) {
                        Navigator.pushReplacementNamed(
                          context,
                          "/users",
                        );
                      }
                    },
                  ),

                  const SizedBox(height: 16),

                  // 📝 Register link
                  TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, "/register");
                    },
                    child: const Text(AppStrings.register),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}