import 'package:flutter/material.dart';

class AppElevatedButton extends StatelessWidget {
  const AppElevatedButton({
    super.key,
    this.margin,
    this.padding,
    this.alignment,
    this.backgroundColor,
    this.disabledBackgroundColor,
    this.disabledForegroundColor,
    this.foregroundColor,
    this.shadowColor,
    this.side,
    this.shape,
    this.elevation,
    required this.onPressed,
    required this.child,
  });

  final EdgeInsetsGeometry? margin, padding;
  final AlignmentGeometry? alignment;
  final Color? backgroundColor,
      disabledBackgroundColor,
      disabledForegroundColor,
      foregroundColor,
      shadowColor;
  final BorderSide? side;
  final OutlinedBorder? shape;
  final double? elevation;
  final VoidCallback onPressed;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,

      width: double.maxFinite,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          alignment: alignment,

          backgroundColor: backgroundColor,
          disabledBackgroundColor: disabledBackgroundColor,
          disabledForegroundColor: disabledForegroundColor,
          elevation: elevation,
          foregroundColor: foregroundColor,
          shape: shape,
          shadowColor: shadowColor,
          padding: padding,
          side: side,
        ),
        child: child,
      ),
    );
  }
}
