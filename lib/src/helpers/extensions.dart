import 'package:flutter/widgets.dart';
import 'package:week_day_picker/src/states/color_provider.dart';
import 'package:week_day_picker/src/states/size_provider.dart';
import 'package:week_day_picker/src/states/weekday_provider.dart';
import 'package:week_day_picker/src/states/weekday_state.dart';

///String Extension
///
///[capitalize] : Capitalize first character
extension StringExtension on String {
  ///String Extension
  ///
  ///[capitalize] : Capitalize first character
  String capitalize() {
    return "${this[0].toUpperCase()}${substring(1).toLowerCase()}";
  }
}

///BuildContext extension
///
///[appState] : replace AppStateScope.of(context) with context.appState
extension ContextHelper on BuildContext {
  ///BuildContext extension
  ///
  ///[appState] : replace AppStateScope.of(context) with context.appState
  WeekDayState get appState => WeekDayProvider.of(this);

  ///[color] : replace AppStateScope.of(context) with context.color
  ColorProvider get color => ColorProvider.of(this);

  ///[size] : replace AppStateScope.of(context) with context.color
  SizeProvider get widgetSize => SizeProvider.of(this);
}

///DateTime extension
///
///[timeToZero] : set the time to 0
extension DateTimeExt on DateTime {
  ///DateTime extension
  ///
  ///[timeToZero] : set the time to 0
  DateTime get dateOnly {
    return DateTime(year, month, day);
  }

  ///[addDays] : move by a number of calendar days, the time is set to 0
  ///
  ///Adding a [Duration] of 24 hours gives a wrong day when the daylight saving
  ///time changes, because this day has 23 or 25 hours.
  DateTime addDays(int days) {
    return DateTime(year, month, day + days);
  }

  //bool get isBeforeOrEquals
}
