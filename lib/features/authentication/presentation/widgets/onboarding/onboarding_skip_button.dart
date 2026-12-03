import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:red_drop/core/common/buttons/text_button.dart';
import 'package:red_drop/core/constants/color.dart';
import 'package:red_drop/core/constants/size.dart';
import 'package:red_drop/core/constants/text.dart';
import 'package:red_drop/features/authentication/presentation/bloc/onboarding/onboarding_bloc.dart';
import 'package:red_drop/features/authentication/presentation/bloc/onboarding/onboarding_event.dart';
import 'package:red_drop/features/authentication/presentation/bloc/onboarding/onboarding_state.dart';

class OnboardingSkipButton extends StatelessWidget {
  const OnboardingSkipButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topRight,
      child: Padding(
        padding: const EdgeInsets.only(
          top: AppSizes.appBarHeight,
          right: AppSizes.defaultSpace,
        ),
        child: BlocSelector<OnboardingBloc, OnboardingState, bool>(
          selector: (state) {
            return state is Success && state.currentPage == 2;
          },
          builder: (context, state) {
            return state
                ? SizedBox()
                : AppTextButton(
                    text: AppTexts.skip,
                    color: AppColors.textSecondery,
                    onPressed: () {
                      context.read<OnboardingBloc>().add(SkipPress());
                    },
                  );
          },
        ),
      ),
    );
  }
}
