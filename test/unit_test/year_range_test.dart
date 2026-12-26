import 'package:flutter_test/flutter_test.dart';
import 'package:week_day_picker/src/services/week_day_service.dart';
import 'package:week_day_picker/src/states/settings_state.dart';
import 'package:week_day_picker/src/states/weekday_state.dart';
import 'package:week_day_picker/week_day_picker.dart';

WeekDayState _state({
  required DateTime firstDate,
  required DateTime lastDate,
  required DateTime currentDate,
  DateTime? initialDate,
}) {
  return WeekDayState(
    service: WeekDayService(
      settings: SettingsState(
        firstDate: firstDate,
        lastDate: lastDate,
        currentDate: currentDate,
        selectableDay: null,
        selectableDayInWeek: null,
        selectableBitwiseOperator: BitwiseOperator.and,
      ),
    ),
    initialDate: initialDate,
  );
}

void _expectInLists(WeekDayState state) {
  expect(state.years, contains(state.year.value));
  expect(state.months.value.months, contains(state.months.value.month));
}

void main() {
  final firstDate = DateTime(2021, 1, 13);
  final lastDate = DateTime(2023, 10, 19);

  test('current date after the last date shows the last year', () {
    final state = _state(
      firstDate: firstDate,
      lastDate: lastDate,
      currentDate: DateTime(2026, 12, 26),
    );
    expect(state.year.value, 2023);
    expect(state.months.value.month.count, 10);
  });

  test('current date before the first date shows the first year', () {
    final state = _state(
      firstDate: firstDate,
      lastDate: lastDate,
      currentDate: DateTime(2019, 6, 1),
    );
    expect(state.year.value, 2021);
    expect(state.months.value.month.count, 1);
  });

  test('the first week can begin in the year before the first date', () {
    final state = _state(
      firstDate: DateTime(2021),
      lastDate: lastDate,
      currentDate: DateTime(2021, 1, 20),
    );
    while (!state.isFirst.value) {
      state.previousWeek();
      _expectInLists(state);
    }
    expect(state.days.value.first.day.year, 2020);
    expect(state.year.value, 2021);
  });

  test('the year matches the month when the week begins in December', () {
    final state = _state(
      firstDate: firstDate,
      lastDate: lastDate,
      currentDate: DateTime(2022, 6, 1),
      initialDate: DateTime(2023),
    );
    expect(state.days.value.first.day, DateTime(2022, 12, 28));
    expect(state.months.value.month.count, 12);
    expect(state.year.value, 2022);
  });

  test('year and month are always in their list', () {
    for (int day = 0; day < 7; day++) {
      for (final year in [2019, 2022, 2026]) {
        for (final initialDate in [null, firstDate, DateTime(2023), lastDate]) {
          final state = _state(
            firstDate: firstDate,
            lastDate: lastDate,
            currentDate: DateTime(year, 6, 1 + day),
            initialDate: initialDate,
          );
          _expectInLists(state);
          while (!state.isFirst.value) {
            state.previousWeek();
            _expectInLists(state);
          }
          while (!state.isLast.value) {
            state.nextWeek();
            _expectInLists(state);
          }
        }
      }
    }
  });
}
