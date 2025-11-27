import 'package:intl/intl.dart';

class CalculatorLogic {
  // Chuẩn hóa biểu thức trước khi tính (ví dụ: thay × thành *)
  static String normalizeExpression(String expression) {
    String finalExpression = expression;
    finalExpression = finalExpression.replaceAll('×', '*');
    finalExpression = finalExpression.replaceAll('÷', '/');
    finalExpression = finalExpression.replaceAll('±', '-');
    finalExpression = finalExpression.replaceAll('π', '3.14159265');
    finalExpression = finalExpression.replaceAll('e', '2.71828182');
    return finalExpression;
  }

  // Định dạng kết quả cho đẹp (ví dụ: 1234.567)
  static String formatResult(double value) {
    NumberFormat formatter = NumberFormat("#,##0.##########", "en_US");
    return formatter.format(value);
  }
}
