import 'package:go_router/go_router.dart';
import 'package:red_drop/core/router/router_name.dart';
import 'package:red_drop/core/router/router_path.dart';
import 'package:red_drop/features/authentication/presentation/pages/splash_page.dart';


  final GoRouter routers = GoRouter(
    initialLocation: RouterPath.splash,
    routes: [
      GoRoute(
        name: RouterName.splash,
        path: RouterPath.splash,
        builder: (context, state) => SplashPage(),
      ),
    ],
  );
