import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:red_drop/core/constants/color.dart';
import 'package:red_drop/core/constants/size.dart';
import 'package:red_drop/core/utilities/helpers/device_helper.dart';

class OnboardingView extends StatelessWidget {
  const OnboardingView({
    super.key,
    required this.title,
    required this.subtitle,
    required this.animation,
  });

  final String title, subtitle, animation;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.defaultSpace),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            height: DeviceHelper.getScreenHeight(context) / 4,
            child: Lottie.asset(animation),
          ),
          SizedBox(height: AppSizes.spaceBtwSections),
          Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.headlineMedium!.copyWith(color: AppColors.primary),
          ),
          SizedBox(height: AppSizes.spaceBtwItems),
          Text(
            subtitle,
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
