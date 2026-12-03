import 'package:equatable/equatable.dart';

abstract class OnboardingState extends Equatable {
  @override
  List<Object?> get props => [];
}

class InitialSate extends OnboardingState {}

class Loading extends OnboardingState {}

class Success extends OnboardingState {
  final int currentPage;

  Success({required this.currentPage});

  Success copyWith({int? currentPage}) {
    return Success(currentPage: currentPage ?? this.currentPage);
  }

  @override
  List<Object?> get props => [currentPage];
}
