import 'package:intl/intl.dart';

/// Date format used for dives on the Home dashboard.
String formatDiveDate(DateTime date) => DateFormat('dd/MM/yyyy').format(date);

/// Depth in meters with one decimal.
String formatDepth(double meters) => '${meters.toStringAsFixed(1)} m';

/// Duration in whole minutes.
String formatMinutes(double minutes) => '${minutes.toStringAsFixed(0)} min';
