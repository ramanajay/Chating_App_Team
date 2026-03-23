import 'package:flutter/material.dart';
import '../../../core/base/base_view.dart';
import '../viewmodel/splash_viewmodel.dart';
import '../../../core/constants/app_constants.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<SplashViewModel>(
      viewModel: SplashViewModel(),
      onModelReady: (vm) async {
        final route = await vm.init();
        Navigator.pushReplacementNamed(context, route);
      },
      builder: (context, vm, _) {
        return Scaffold(
          body: Center(
            child: Text(
              AppConstants.appName,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        );
      },
    );
  }
}