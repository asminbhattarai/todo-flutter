import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF6366F1);
  static const Color secondary = Color(0xFF8B5CF6);
  static const Color accent = Color(0xFFEC4899);
  static const Color background = Color(0xFFFAFAFA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color error = Color(0xFFEF4444);
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color textPrimary = Color(0xFF1F2937);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color border = Color(0xFFE5E7EB);
  static const Color divider = Color(0xFFF3F4F6);
}

class AppSpacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;
}

class AppRadius {
  static const double sm = 4.0;
  static const double md = 8.0;
  static const double lg = 12.0;
  static const double xl = 16.0;
  static const double full = 999.0;
}

class AppDuration {
  static const Duration fast = Duration(milliseconds: 200);
  static const Duration normal = Duration(milliseconds: 300);
  static const Duration slow = Duration(milliseconds: 500);
}

class DefaultCategories {
  static const List<Map<String, dynamic>> categories = [
    {
      'name': 'Work',
      'icon': '💼',
      'color': Color(0xFF6366F1),
    },
    {
      'name': 'Personal',
      'icon': '👤',
      'color': Color(0xFF8B5CF6),
    },
    {
      'name': 'Shopping',
      'icon': '🛒',
      'color': Color(0xFFEC4899),
    },
    {
      'name': 'Health',
      'icon': '💪',
      'color': Color(0xFF10B981),
    },
    {
      'name': 'Learning',
      'icon': '📚',
      'color': Color(0xFFF59E0B),
    },
  ];
}
