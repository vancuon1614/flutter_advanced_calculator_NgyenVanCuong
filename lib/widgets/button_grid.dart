import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/calculator_provider.dart';
import 'calculator_button.dart';

class ButtonGrid extends StatelessWidget {
  const ButtonGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CalculatorProvider>(context, listen: false);
    final colorScheme = Theme.of(context).colorScheme;

    // Định nghĩa màu sắc nút dựa trên Theme
    final Color btnNum = colorScheme.surfaceVariant; // Màu nút số
    final Color btnOp = colorScheme.tertiary; // Màu nút phép tính (Accent)
    final Color btnFunc = colorScheme.secondary; // Màu nút chức năng (C, %)

    // Helper để tạo hàng nút
    Widget buildRow(
      List<String> labels,
      List<Color> colors,
      List<Color> textColors,
    ) {
      return Row(
        children: List.generate(labels.length, (index) {
          return CalculatorButton(
            label: labels[index],
            backgroundColor: colors[index],
            textColor: textColors[index],
            onTap: () {
              String val = labels[index];
              if (val == 'C') {
                provider.clear();
              } else if (val == '=') {
                provider.calculate();
              } else if (val == '⌫') {
                // Nút xóa lùi (thay thế CE tạm thời cho logic đơn giản)
                provider.deleteLast();
              } else {
                provider.addToExpression(val);
              }
            },
          );
        }),
      );
    }

    // Bảng nút chế độ Basic [cite: 100]
    return Column(
      children: [
        buildRow(['C', '⌫', '%', '÷'], [btnFunc, btnFunc, btnFunc, btnOp], [
          Colors.white,
          Colors.white,
          Colors.white,
          Colors.white,
        ]),
        buildRow(['7', '8', '9', '×'], [btnNum, btnNum, btnNum, btnOp], [
          colorScheme.onSurface,
          colorScheme.onSurface,
          colorScheme.onSurface,
          Colors.white,
        ]),
        buildRow(['4', '5', '6', '-'], [btnNum, btnNum, btnNum, btnOp], [
          colorScheme.onSurface,
          colorScheme.onSurface,
          colorScheme.onSurface,
          Colors.white,
        ]),
        buildRow(['1', '2', '3', '+'], [btnNum, btnNum, btnNum, btnOp], [
          colorScheme.onSurface,
          colorScheme.onSurface,
          colorScheme.onSurface,
          Colors.white,
        ]),
        buildRow(['±', '0', '.', '='], [btnNum, btnNum, btnNum, btnOp], [
          colorScheme.onSurface,
          colorScheme.onSurface,
          colorScheme.onSurface,
          Colors.white,
        ]),
      ],
    );
  }
}
