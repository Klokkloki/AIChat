import 'package:flutter/material.dart';

class BlobDecoration extends StatelessWidget {
  final bool isDarkTheme;

  const BlobDecoration({Key? key, required this.isDarkTheme}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: -100,
          left: -100,
          child: Container(
            width: 300,
            height: 300,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isDarkTheme ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05),
            ),
          ),
        ),
        Positioned(
          bottom: -50,
          right: -50,
          child: Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isDarkTheme ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05),
            ),
          ),
        ),
      ],
    );
  }
}