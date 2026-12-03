
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:red_drop/core/common/buttons/elevated_button.dart';
import 'package:red_drop/core/constants/size.dart';
import 'package:red_drop/core/constants/text.dart';
import 'package:red_drop/core/router/router_name.dart';
import 'package:red_drop/features/authentication/presentation/bloc/onboarding/onboarding_bloc.dart';
import 'package:red_drop/features/authentication/presentation/bloc/onboarding/onboarding_event.dart';
import 'package:red_drop/features/authentication/presentation/bloc/onboarding/onboarding_state.dart';

class OnboardingNextButton extends StatelessWidget {
  const OnboardingNextButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: BlocSelector<OnboardingBloc, OnboardingState, bool>(
        selector: (state) {
          return state is Success && state.currentPage == 2;
        },
        builder: (context, state) {
          return AppElevatedButton(
            margin: const EdgeInsets.symmetric(
              horizontal: AppSizes.defaultSpace,
              vertical: AppSizes.defaultSpace / 2,
            ),
    
            onPressed: () {
              state
                  ? context.replaceNamed(RouterNames.login)
                  : context.read<OnboardingBloc>().add(ButtonPress());
            },
            child: Text(state ? AppTexts.getStarted : AppTexts.next),
          );
        },
      ),
    );
  }
}
