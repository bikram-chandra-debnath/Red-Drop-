import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:red_drop/core/constants/color.dart';
import 'package:red_drop/core/constants/size.dart';
import 'package:red_drop/features/authentication/presentation/bloc/onboarding/onboarding_bloc.dart';
import 'package:red_drop/features/authentication/presentation/bloc/onboarding/onboarding_event.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingPageIndicator extends StatelessWidget {
  const OnboardingPageIndicator({
    super.key,
    required this._pageController,
  });

  final PageController _pageController;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: const EdgeInsets.only(bottom: AppSizes.defaultSpace * 6),
        child: SmoothPageIndicator(
          onDotClicked: (index) {
            context.read<OnboardingBloc>().add(
              DotPress(currentIndex: index),
            );
          },
          controller: _pageController,
          count: 3,
          effect: ExpandingDotsEffect(
            activeDotColor: AppColors.primary,
            dotHeight: 6,
            expansionFactor: 6,
            dotWidth: 6,
          ),
        ),
      ),
    );
  }
}
