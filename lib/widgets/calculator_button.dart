import 'package:flutter/material.dart';

class CalculatorButton extends StatelessWidget {
  final String label;
  final Color bgColor;
  final Color textColor;
  final VoidCallback onTap;

  const CalculatorButton({
    super.key,
    required this.label,
    required this.onTap,
    required this.bgColor,
    this.textColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(2.0),
        child: InkWell(
          onTap: onTap,
          child: Container(
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(8), 
            ),
            alignment: Alignment.center,
            child: LayoutBuilder(
              builder: (context, constraints) {
                return Text(
                  label,
                  style: TextStyle(
                    color: textColor,
                    fontSize: constraints.maxHeight * 0.35,
                    fontWeight: FontWeight.w500,
                  ),
                );
              }
            ),
          ),
        ),
      ),
    );
  }
}