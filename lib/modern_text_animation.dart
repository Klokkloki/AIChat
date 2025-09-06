import 'package:flutter/material.dart';

class ModernTextAnimation extends StatefulWidget {
  final String text;
  final TextStyle style;
  final Duration duration;
  final Duration startDelay;

  const ModernTextAnimation({
    super.key,
    required this.text,
    required this.style,
    required this.duration,
    this.startDelay = Duration.zero,
  });

  @override
  State<ModernTextAnimation> createState() => _ModernTextAnimationState();
}

class _ModernTextAnimationState extends State<ModernTextAnimation> with TickerProviderStateMixin {
  late AnimationController _controller;
  late List<Animation<double>> _opacityAnimations;
  late List<Animation<Offset>> _offsetAnimations;
  late List<Animation<double>> _scaleAnimations;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.duration,
      vsync: this,
    );

    // Создаем анимации для каждой буквы
    _opacityAnimations = List.generate(
      widget.text.length,
          (index) => Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: _controller,
          curve: Interval(
            index / widget.text.length * 0.5,
            (index / widget.text.length * 0.5) + 0.5,
            curve: Curves.easeOut,
          ),
        ),
      ),
    );

    _offsetAnimations = List.generate(
      widget.text.length,
          (index) => Tween<Offset>(begin: const Offset(0, -0.2), end: Offset.zero).animate(
        CurvedAnimation(
          parent: _controller,
          curve: Interval(
            index / widget.text.length * 0.5,
            (index / widget.text.length * 0.5) + 0.5,
            curve: Curves.easeOut,
          ),
        ),
      ),
    );

    _scaleAnimations = List.generate(
      widget.text.length,
          (index) => Tween<double>(begin: 0.8, end: 1.0).animate(
        CurvedAnimation(
          parent: _controller,
          curve: Interval(
            index / widget.text.length * 0.5,
            (index / widget.text.length * 0.5) + 0.5,
            curve: Curves.easeOut,
          ),
        ),
      ),
    );

    Future.delayed(widget.startDelay, () {
      if (mounted) {
        _controller.forward();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: widget.text.split('').asMap().entries.map((entry) {
        final index = entry.key;
        final char = entry.value;
        return AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Transform.translate(
              offset: _offsetAnimations[index].value,
              child: FadeTransition(
                opacity: _opacityAnimations[index],
                child: Transform.scale(
                  scale: _scaleAnimations[index].value,
                  child: Text(
                    char,
                    style: widget.style,
                  ),
                ),
              ),
            );
          },
        );
      }).toList(),
    );
  }
}