import 'package:intl/intl.dart';

extension DateTimeExtension on DateTime {
  String toFormattedDate() {
    return DateFormat('MMM dd, yyyy').format(this);
  }

  String toFormattedTime() {
    return DateFormat('hh:mm a').format(this);
  }

  String toFormattedDateTime() {
    return DateFormat('MMM dd, yyyy - hh:mm a').format(this);
  }

  bool isToday() {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  bool isTomorrow() {
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    return year == tomorrow.year && month == tomorrow.month && day == tomorrow.day;
  }

  bool isOverdue() {
    return isBefore(DateTime.now()) && !isToday();
  }

  String getRelativeDate() {
    if (isToday()) {
      return 'Today';
    } else if (isTomorrow()) {
      return 'Tomorrow';
    } else if (isOverdue()) {
      return 'Overdue';
    } else {
      return toFormattedDate();
    }
  }
}

extension StringExtension on String {
  String capitalize() {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1);
  }

  String truncate(int length) {
    if (this.length <= length) return this;
    return '${substring(0, length)}...';
  }
}
