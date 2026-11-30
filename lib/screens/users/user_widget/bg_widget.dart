import 'package:flutter/material.dart';

Widget bgWidget({required Widget child, double? height}) {
  return Stack(
    children: [
      // 🎨 Top pink background section (e.g., for profile header)
      Positioned(
        top: 0,
        left: 0,
        right: 0,
        height: height ?? 300, // Default 250 for consistent header size
        child: Container(
          decoration: const BoxDecoration(
            color: Color.fromARGB(255, 255, 150, 201), // Soft Pink
          ),
        ),
      ),

      // 👇 Main content overlaid
      Positioned.fill(
        child: child,
      ),
    ],
  );
}
