import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

// Import các module hỗ trợ (Đảm bảo bạn đã tạo các file này)
import '../models/calculation_history.dart';
import '../services/storage_service.dart';
import '../utils/calculator_logic.dart';

class CalculatorProvider extends ChangeNotifier {
  String _expression = '';
  String _result = '0';

  // Danh sách lịch sử (Fix lỗi: undefined getter 'history')
  List<CalculationHistory> _history = [];

  // Dịch vụ lưu trữ
  final StorageService _storageService = StorageService();

  // Getters để UI truy cập
  String get expression => _expression;
  String get result => _result;
  List<CalculationHistory> get history => _history;

  // Constructor: Tự động tải lịch sử khi mở app
  CalculatorProvider() {
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    _history = await _storageService.getHistory();
    notifyListeners();
  }

  void addToExpression(String value) {
    _expression += value;
    notifyListeners();
  }

  void clear() {
    _expression = '';
    _result = '0';
    notifyListeners();
  }

  void deleteLast() {
    if (_expression.isNotEmpty) {
      _expression = _expression.substring(0, _expression.length - 1);
      notifyListeners();
    }
  }

  void calculate() {
    if (_expression.isEmpty) return;

    try {
      // 1. Chuẩn hóa biểu thức (Thay thế x, ÷, ...) dùng Utils
      String finalExpression = CalculatorLogic.normalizeExpression(_expression);

      // 2. Tính toán dùng thư viện math_expressions
      Parser p = Parser();
      Expression exp = p.parse(finalExpression);
      ContextModel cm = ContextModel();
      double eval = exp.evaluate(EvaluationType.REAL, cm);

      // 3. Format kết quả dùng Utils
      _result = CalculatorLogic.formatResult(eval);

      // 4. Lưu vào lịch sử
      _addToHistory(_expression, _result);
    } catch (e) {
      _result = "Error";
    }
    notifyListeners();
  }

  // Hàm thêm vào lịch sử (Logic nội bộ)
  void _addToHistory(String expr, String res) {
    final newItem = CalculationHistory(
      expression: expr,
      result: res,
      timestamp: DateTime.now(),
    );

    // Thêm vào đầu danh sách để hiển thị cái mới nhất trước
    _history.insert(0, newItem);

    // Giới hạn lưu 50 mục (theo yêu cầu đề bài)
    if (_history.length > 50) {
      _history.removeLast();
    }

    // Lưu xuống bộ nhớ máy
    _storageService.saveHistory(_history);
  }

  // Hàm xóa lịch sử (Fix lỗi: undefined method 'clearHistory')
  void clearHistory() {
    _history.clear();
    _storageService.saveHistory([]); // Xóa trong bộ nhớ máy
    notifyListeners();
  }
}
