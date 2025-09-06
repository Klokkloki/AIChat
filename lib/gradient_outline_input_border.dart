import 'package:flutter/material.dart';

class GradientOutlineInputBorder extends InputBorder {
  final bool isFocused;
  final BorderRadius borderRadius;
  final double borderWidth;
  final List<Color> gradientColors;
  final Animation<double>? animation;

  const GradientOutlineInputBorder({
    this.isFocused = false,
    this.borderRadius = const BorderRadius.all(Radius.circular(4.0)),
    this.borderWidth = 1.0,
    this.gradientColors = const [Colors.green, Colors.blue, Colors.purple, Colors.green],
    this.animation,
  });

  @override
  InputBorder copyWith({
    BorderSide? borderSide,
    bool? isFocused,
    BorderRadius? borderRadius,
    double? borderWidth,
    List<Color>? gradientColors,
    Animation<double>? animation,
  }) {
    return GradientOutlineInputBorder(
      isFocused: isFocused ?? this.isFocused,
      borderRadius: borderRadius ?? this.borderRadius,
      borderWidth: borderWidth ?? this.borderWidth,
      gradientColors: gradientColors ?? this.gradientColors,
      animation: animation ?? this.animation,
    );
  }

  @override
  bool get isOutline => true;

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.all(borderWidth);

  @override
  void paint(
      Canvas canvas,
      Rect rect, {
        double? gapStart,
        double gapExtent = 0.0,
        double gapPercentage = 0.0,
        TextDirection? textDirection,
      }) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = borderWidth;

    if (isFocused && animation != null) {
      final shader = LinearGradient(
        colors: gradientColors,
        stops: [
          (animation!.value * 0.5) % 1.0,
          (animation!.value * 0.75) % 1.0,
          animation!.value % 1.0,
          (animation!.value + 0.25) % 1.0,
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        tileMode: TileMode.mirror,
      ).createShader(rect);

      paint.shader = shader;
    } else {
      paint.color = Colors.grey;
    }

    final rrect = borderRadius.resolve(textDirection).toRRect(rect);
    canvas.drawRRect(rrect, paint);
  }

  @override
  ShapeBorder? lerpFrom(ShapeBorder? a, double t) {
    if (a is GradientOutlineInputBorder) {
      return GradientOutlineInputBorder(
        isFocused: isFocused,
        borderRadius: BorderRadius.lerp(a.borderRadius, borderRadius, t)!,
        borderWidth: a.borderWidth + (borderWidth - a.borderWidth) * t,
        gradientColors: gradientColors,
        animation: animation,
      );
    }
    return super.lerpFrom(a, t);
  }

  @override
  ShapeBorder? lerpTo(ShapeBorder? b, double t) {
    if (b is GradientOutlineInputBorder) {
      return GradientOutlineInputBorder(
        isFocused: isFocused,
        borderRadius: BorderRadius.lerp(b.borderRadius, borderRadius, t)!,
        borderWidth: b.borderWidth + (borderWidth - b.borderWidth) * t,
        gradientColors: gradientColors,
        animation: animation,
      );
    }
    return super.lerpTo(b, t);
  }

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) {
    return Path()
      ..addRRect(
        borderRadius
            .resolve(textDirection)
            .toRRect(rect)
            .deflate(borderWidth),
      );
  }

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
    return Path()
      ..addRRect(
        borderRadius.resolve(textDirection).toRRect(rect),
      );
  }

  @override
  InputBorder scale(double t) {
    return GradientOutlineInputBorder(
      isFocused: isFocused,
      borderRadius: borderRadius,
      borderWidth: borderWidth * t,
      gradientColors: gradientColors,
      animation: animation,
    );
  }
}