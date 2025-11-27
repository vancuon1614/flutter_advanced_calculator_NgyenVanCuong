import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/calculator_provider.dart';

class DisplayArea extends StatelessWidget {
  const DisplayArea({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CalculatorProvider>(context);
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24.0), // Screen padding [cite: 33]
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(
          bottom: Radius.circular(24),
        ), // [cite: 32]
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Biểu thức đang nhập (Scrollable) [cite: 89]
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            reverse: true, // Luôn hiện phần cuối của biểu thức
            child: Text(
              provider.expression,
              style: theme.textTheme.headlineMedium?.copyWith(
                color: theme.colorScheme.onSurface,
                fontSize: 32, // Roboto Medium 32px [cite: 30]
              ),
            ),
          ),
          const SizedBox(height: 20),
          // Kết quả (Màu nhạt hơn) [cite: 90]
          Text(
            provider.result,
            style: theme.textTheme.headlineSmall?.copyWith(
              color: theme.colorScheme.secondary, // Dimmed color
              fontSize: 24,
            ),
          ),
        ],
      ),
    );
  }
}
