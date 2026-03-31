import 'package:go_router/go_router.dart';
import 'package:localsphere/features/auth/presentation/screens/get_started_screen.dart';
import 'package:localsphere/features/auth/presentation/screens/login_screen.dart';
import 'package:localsphere/features/auth/presentation/screens/register_screen.dart';

import '../../features/auth/presentation/screens/splash.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/get-started',
        builder: (context, state) => const GetStartedScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
    ],
  );
}