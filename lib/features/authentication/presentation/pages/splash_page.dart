import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:red_drop/core/constants/animtaions.dart';
import 'package:red_drop/core/constants/size.dart';
import 'package:red_drop/core/router/router_name.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 3), () {
      context.goNamed(RouterNames.splash);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSizes.spaceBtwSections * 2,
          ),
          child: Lottie.asset(Animtaions.redDropLogo),
        ),
      ),
    );
  }
}
