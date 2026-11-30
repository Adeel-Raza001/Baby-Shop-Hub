import 'package:drawer/consts/colors.dart';
import 'package:flutter/material.dart';

class BeveledButton extends StatelessWidget {
  const BeveledButton(
      {super.key,
      required this.title,
      required this.onTap,
      required this.width});

  final String title;
  final VoidCallback onTap;
  final double width;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: ElevatedButton(
          style: ElevatedButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 99, 102, 103),
              foregroundColor: Colors.white,
              shape: BeveledRectangleBorder(
                  borderRadius: BorderRadius.circular(5))),
          onPressed: onTap,
          child: Text(title, style: const TextStyle(fontSize: 18))),
    );
  }
}
