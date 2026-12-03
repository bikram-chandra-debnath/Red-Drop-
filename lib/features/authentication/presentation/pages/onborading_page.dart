import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:red_drop/core/constants/animtaions.dart';
import 'package:red_drop/core/constants/text.dart';
import 'package:red_drop/features/authentication/presentation/bloc/onboarding/onboarding_bloc.dart';
import 'package:red_drop/features/authentication/presentation/bloc/onboarding/onboarding_event.dart';
import 'package:red_drop/features/authentication/presentation/bloc/onboarding/onboarding_state.dart';
import 'package:red_drop/features/authentication/presentation/widgets/onboarding/onbaording_next_button.dart';
import 'package:red_drop/features/authentication/presentation/widgets/onboarding/onboarding_page_indicator.dart';
import 'package:red_drop/features/authentication/presentation/widgets/onboarding/onboarding_skip_button.dart';
import 'package:red_drop/features/authentication/presentation/widgets/onboarding/onboarding_view.dart';

class OnboradingPage extends StatefulWidget {
  const OnboradingPage({super.key});

  @override
  State<OnboradingPage> createState() => _OnboradingPageState();
}

class _OnboradingPageState extends State<OnboradingPage> {
  late final PageController _pageController;

  @override
  void initState() {
    _pageController = PageController();
    super.initState();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // OnBoarding pages
          BlocListener<OnboardingBloc, OnboardingState>(
            listener: (context, state) {
              if (state is Success && _pageController.hasClients) {
                if (_pageController.page != state.currentPage) {
                  _pageController.jumpToPage(
                    state.currentPage,
                    // duration: Duration(milliseconds: 100),
                    // curve: Curves.easeIn,
                  );
                }
              }
            },
            child: BlocBuilder<OnboardingBloc, OnboardingState>(
              builder: (context, state) {
                return PageView(
                  controller: _pageController,
                  onPageChanged: (value) {
                    context.read<OnboardingBloc>().add(
                      PageChange(currentIndex: value),
                    );
                  },
                  children: [
                    // Onboarding 1
                    OnboardingView(
                      animation: AppAnimtaions.onboarding1,
                      title: AppTexts.onBoardingTitle1,
                      subtitle: AppTexts.onBoardingSubtitle1,
                    ),
                    // Onboarding 2
                    OnboardingView(
                      animation: AppAnimtaions.onboarding2,
                      title: AppTexts.onBoardingTitle2,
                      subtitle: AppTexts.onBoardingSubtitle2,
                    ),
                    // Onboarding 3
                    OnboardingView(
                      animation: AppAnimtaions.onboarding3,
                      title: AppTexts.onBoardingTitle3,
                      subtitle: AppTexts.onBoardingSubtitle3,
                    ),
                  ],
                );
              },
            ),
          ),

          // Page Indicator
          OnboardingPageIndicator(pageController: _pageController),

          // skip Button
          OnboardingSkipButton(),
          // Next Button
          OnboardingNextButton(),
        ],
      ),
    );
  }
}
