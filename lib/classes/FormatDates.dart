import 'package:intl/intl.dart';

class FormatDates {
  /// Formats a DateTime or ISO8601 String to "Nov 15, 2025"
  String dateFormatShortMonthDayYear(dynamic date) {
    final dt = _parseDate(date);
    return DateFormat.yMMMd().format(dt);
  }

  /// Formats a DateTime or ISO8601 String to day number only, e.g., "15"
  String dateFormatDayNumber(dynamic date) {
    final dt = _parseDate(date);
    return DateFormat.d().format(dt);
  }

  /// Formats a DateTime or ISO8601 String to short weekday name, e.g., "Fri"
  String dateFormatShortDayName(dynamic date) {
    final dt = _parseDate(date);
    return DateFormat.E().format(dt);
  }

  /// Private helper to safely parse a String or return the DateTime itself
  DateTime _parseDate(dynamic date) {
    if (date is DateTime) {
      return date;
    } else if (date is String) {
      try {
        return DateTime.parse(date);
      } catch (e) {
        // If parsing fails, return current date as fallback
        return DateTime.now();
      }
    } else {
      // Fallback for unsupported types
      return DateTime.now();
    }
  }
}
