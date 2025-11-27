import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/calculation_history.dart';

class StorageService {
  static const String _historyKey = 'calc_history';
  static const String _themeKey = 'theme_mode';

  // Lưu danh sách lịch sử
  Future<void> saveHistory(List<CalculationHistory> history) async {
    final prefs = await SharedPreferences.getInstance();
    // Biến đổi list object thành list string để lưu
    final List<String> jsonList = history
        .map((item) => jsonEncode(item.toJson()))
        .toList();
    await prefs.setStringList(_historyKey, jsonList);
  }

  // Lấy danh sách lịch sử
  Future<List<CalculationHistory>> getHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? jsonList = prefs.getStringList(_historyKey);

    if (jsonList == null) return [];

    return jsonList
        .map((item) => CalculationHistory.fromJson(jsonDecode(item)))
        .toList();
  }

  // Lưu trạng thái Theme (Sáng/Tối)
  Future<void> saveThemeMode(bool isDark) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_themeKey, isDark);
  }

  // Lấy trạng thái Theme
  Future<bool?> getThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_themeKey);
  }
}
