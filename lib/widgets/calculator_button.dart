import 'package:flutter/material.dart';

class CalculatorButton extends StatelessWidget {
  final String label;
  final Color backgroundColor;
  final Color textColor;
  final VoidCallback onTap;
  final int flex; // Để dùng cho nút số 0 hoặc nút = nếu cần to hơn

  const CalculatorButton({
    super.key,
    required this.label,
    required this.backgroundColor,
    required this.textColor,
    required this.onTap,
    this.flex = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.all(
          6.0,
        ), // Spacing logic (12px total gap) [cite: 31]
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: backgroundColor,
            foregroundColor: textColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16), // [cite: 32]
            ),
            padding: const EdgeInsets.symmetric(vertical: 22),
            elevation: 2,
          ),
          onPressed: onTap,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 24, // Tăng nhẹ so với 16px để dễ nhìn hơn trên mobile
              fontWeight: FontWeight.w400, // Roboto Regular [cite: 30]
            ),
          ),
        ),
      ),
    );
  }
}
