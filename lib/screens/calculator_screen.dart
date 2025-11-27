import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/display_area.dart';
import '../widgets/button_grid.dart';
import '../providers/theme_provider.dart';
import 'history_screen.dart';

class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Advanced Calculator'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.history),
          tooltip: 'History',
          onPressed: () {
            Navigator.push(
              context,
              // Đã xóa 'const' trước HistoryScreen() để tránh lỗi biên dịch
              MaterialPageRoute(builder: (context) => HistoryScreen()),
            );
          },
        ),
        actions: [
          IconButton(
            icon: Icon(
              themeProvider.isDarkMode ? Icons.light_mode : Icons.dark_mode,
            ),
            onPressed: () {
              themeProvider.toggleTheme(!themeProvider.isDarkMode);
            },
          ),
        ],
      ),
      body: Column(
        children: [
          const Expanded(flex: 2, child: DisplayArea()),
          Expanded(
            flex: 4,
            child: Container(
              padding: const EdgeInsets.all(12),
              child: const ButtonGrid(),
            ),
          ),
        ],
      ),
    );
  }
}
