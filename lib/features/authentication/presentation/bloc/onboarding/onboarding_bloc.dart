import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:red_drop/features/authentication/presentation/bloc/onboarding/onboarding_event.dart';
import 'package:red_drop/features/authentication/presentation/bloc/onboarding/onboarding_state.dart';

class OnboardingBloc extends Bloc<OnboardingEvent, OnboardingState> {
  OnboardingBloc() : super(InitialSate()) {
    on<DotPress>(_onDotPress);
    on<PageChange>(_onPageChange);
    on<ButtonPress>(_onButtonPress);
    on<SkipPress>(_onSkipPress);
  }
  void _onDotPress(DotPress event, Emitter<OnboardingState> emit) {
    emit(Success(currentPage: event.currentIndex));
  }
  void _onPageChange(PageChange event, Emitter<OnboardingState> emit) {
    emit(Success(currentPage: event.currentIndex));
  }

  void _onButtonPress(ButtonPress event, Emitter<OnboardingState> emit) {
    final currentPage = state is Success ? (state as Success).currentPage : 0;
    if (currentPage < 2) {
      emit(Success(currentPage: currentPage + 1));
    }
  }

  void _onSkipPress(SkipPress event, Emitter<OnboardingState> emit) {
    emit(Success(currentPage: 2));
  }
}
