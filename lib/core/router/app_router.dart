import 'package:go_router/go_router.dart';
import 'package:red_drop/core/router/router_name.dart';
import 'package:red_drop/core/router/router_path.dart';
import 'package:red_drop/features/authentication/presentation/pages/login_page.dart';
import 'package:red_drop/features/authentication/presentation/pages/onborading_page.dart';
import 'package:red_drop/features/authentication/presentation/pages/splash_page.dart';

final GoRouter routers = GoRouter(
  initialLocation: RouterPaths.splash,
  routes: [
    GoRoute(
      name: RouterNames.splash,
      path: RouterPaths.splash,
      builder: (context, state) => SplashPage(),
    ),
    GoRoute(
      name: RouterNames.onboarding,
      path: RouterPaths.onboarding,
      builder: (context, state) => OnboradingPage(),
    ),
    GoRoute(
      name: RouterNames.login,
      path: RouterPaths.login,
      builder: (context, state) => LoginPage(),
    ),
  ],
);
