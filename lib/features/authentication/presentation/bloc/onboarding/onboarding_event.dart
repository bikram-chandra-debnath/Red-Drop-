import 'package:equatable/equatable.dart';

abstract class OnboardingEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class ButtonPress extends OnboardingEvent {}

class DotPress extends OnboardingEvent {
  final int currentIndex;
  DotPress({required this.currentIndex});
  @override
  List<Object?> get props => [currentIndex];
}

class PageChange extends OnboardingEvent {
  final int currentIndex;
  PageChange({required this.currentIndex});
  @override
  List<Object?> get props => [currentIndex];
}

class SkipPress extends OnboardingEvent {}
