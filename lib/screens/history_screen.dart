import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/calculator_provider.dart';
import '../models/calculation_history.dart';

class HistoryScreen extends StatelessWidget {
  HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CalculatorProvider>(context);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('History'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          // Nút xóa tất cả lịch sử
          IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: 'Clear History',
            onPressed: () {
              if (provider.history.isNotEmpty) {
                showDialog(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: const Text('Clear History?'),
                    content: const Text('This action cannot be undone.'),
                    actions: [
                      TextButton(
                        child: const Text('Cancel'),
                        onPressed: () => Navigator.of(ctx).pop(),
                      ),
                      TextButton(
                        child: const Text('Clear'),
                        onPressed: () {
                          provider.clearHistory();
                          Navigator.of(ctx).pop();
                        },
                      ),
                    ],
                  ),
                );
              }
            },
          ),
        ],
      ),
      body: provider.history.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.history, size: 80, color: theme.disabledColor),
                  const SizedBox(height: 16),
                  Text(
                    'No History Yet',
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: theme.disabledColor,
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              itemCount: provider.history.length,
              padding: const EdgeInsets.all(16),
              itemBuilder: (context, index) {
                final item = provider.history[index];
                return _buildHistoryItem(context, item, provider);
              },
            ),
    );
  }

  Widget _buildHistoryItem(
    BuildContext context,
    CalculationHistory item,
    CalculatorProvider provider,
  ) {
    final theme = Theme.of(context);

    // Format thời gian (ví dụ: 14:30 - 28/11/2025)
    final timeStr = DateFormat('HH:mm - dd/MM').format(item.timestamp);

    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: theme.colorScheme.surface,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          // Khi bấm vào lịch sử -> Lấy kết quả đó đưa ra màn hình chính
          provider.clear(); // Xóa cái cũ
          provider.addToExpression(item.result); // Điền kết quả cũ vào
          Navigator.pop(context); // Quay lại màn hình chính
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // Biểu thức (vd: 50 + 20)
              Text(
                item.expression,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurface.withOpacity(0.6),
                ),
              ),
              const SizedBox(height: 8),
              // Kết quả (vd: = 70)
              Text(
                '= ${item.result}',
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: theme.colorScheme.tertiary, // Màu điểm nhấn (Accent)
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              // Thời gian
              Text(
                timeStr,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.disabledColor,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
