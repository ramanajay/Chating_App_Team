import 'package:flutter/material.dart';

import '../features/splash/view/splash_view.dart';
import '../features/auth/view/login_view.dart';
import '../features/users/view/users_view.dart';
import '../features/chat/view/chat_view.dart';
import '../core/storage/local_storage.dart';

class AppRoutes {
  static const splash = "/";
  static const login = "/login";
  static const users = "/users";
  static const chat = "/chat";

  static Route generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(
          builder: (_) => const SplashView(),
        );

      case login:
        return MaterialPageRoute(
          builder: (_) => const LoginView(),
        );

      case users:
        return MaterialPageRoute(
          builder: (_) => const UsersView(),
        );

      case chat:
        final args =
        settings.arguments as Map<String, dynamic>?;

        // 🛡️ FULL SAFETY CHECK
        if (args == null ||
            args['conversationId'] == null ||
            args['otherUserId'] == null) {
          return MaterialPageRoute(
            builder: (_) => const Scaffold(
              body: Center(
                child: Text("Invalid chat arguments"),
              ),
            ),
          );
        }

        final int conversationId =
        args['conversationId'] as int;
        final int otherUserId =
        args['otherUserId'] as int;

        return MaterialPageRoute(
          builder: (_) => ChatView(
            conversationId: conversationId,
            myUserId: LocalStorage.getUserIdSync(),
            otherUserId: otherUserId,
          ),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text("Route not found")),
          ),
        );
    }
  }
}