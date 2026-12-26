import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:week_day_picker/src/services/week_day_service.dart';
import 'package:week_day_picker/src/states/settings_state.dart';
import 'package:week_day_picker/week_day_picker.dart';

Widget _launcher({Locale? locale}) {
  return Builder(
    builder: (context) => Center(
      child: GestureDetector(
        onTap: () => WeekDayPicker(
          context: context,
          firstDate: DateTime(2026),
          lastDate: DateTime(2026, 12, 31),
          currentDate: DateTime(2026, 6, 3),
          initialDate: DateTime(2026, 6, 4),
          locale: locale,
        ).show(),
        child: const Text('open'),
      ),
    ),
  );
}

Future<void> _open(WidgetTester tester, Widget app) async {
  await tester.pumpWidget(app);
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('locale without localizations delegates does not throw', (
    tester,
  ) async {
    await _open(
      tester,
      MaterialApp(home: _launcher(locale: const Locale('en', ''))),
    );
    expect(find.text('Cancel'), findsOneWidget);
  });

  testWidgets('use its own locale without changing Intl.defaultLocale', (
    tester,
  ) async {
    final previous = Intl.defaultLocale;
    addTearDown(() => Intl.defaultLocale = previous);
    Intl.defaultLocale = 'fr';
    await _open(
      tester,
      MaterialApp(
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        home: _launcher(locale: const Locale('de')),
      ),
    );
    expect(find.text('Donnerstag 04 juni 2026'), findsOneWidget); // title
    expect(find.text('Juni'), findsOneWidget); // month
    expect(find.text('Freitag'), findsOneWidget); // day
    expect(Intl.defaultLocale, 'fr');

    // The texts built after opening must use the locale of the picker too
    await tester.tap(find.byKey(const Key('nextWeekKey')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Freitag'));
    await tester.pumpAndSettle();
    expect(find.text('Freitag 12 juni 2026'), findsOneWidget);

    await tester.tap(find.text('Abbrechen'));
    await tester.pumpAndSettle();
    expect(Intl.defaultLocale, 'fr');
  });

  testWidgets('opens when today is outside the allowed dates', (tester) async {
    await _open(
      tester,
      MaterialApp(
        home: Builder(
          builder: (context) => GestureDetector(
            // Without currentDate, the picker uses the system date
            onTap: () => WeekDayPicker(
              context: context,
              firstDate: DateTime(2021, 1, 13),
              lastDate: DateTime(2023, 10, 19),
            ).show(),
            child: const Text('open'),
          ),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
    expect(find.text('October'), findsOneWidget);
    expect(find.text('2023'), findsOneWidget);
  });

  testWidgets('works without the MaterialApp of material_ui', (tester) async {
    // Same situation as an application that still use flutter/material.dart
    await _open(
      tester,
      WidgetsApp(
        color: const Color(0xFF000000),
        pageRouteBuilder: <T>(settings, builder) => PageRouteBuilder<T>(
          settings: settings,
          pageBuilder: (context, _, _) => builder(context),
        ),
        home: _launcher(locale: const Locale('fr')),
      ),
    );
    expect(find.text('Annuler'), findsOneWidget);
  });

  for (final platform in [TargetPlatform.macOS, TargetPlatform.android]) {
    testWidgets('OK and Cancel are at least 72x40 on ${platform.name}', (
      tester,
    ) async {
      await _open(
        tester,
        MaterialApp(
          theme: ThemeData(platform: platform),
          home: _launcher(),
        ),
      );
      final buttons = find.byType(TextButton);
      expect(buttons, findsNWidgets(2));
      for (int i = 0; i < 2; i++) {
        final size = tester.getSize(
          find.descendant(of: buttons.at(i), matching: find.byType(Material)),
        );
        expect(size.width, greaterThanOrEqualTo(72));
        expect(size.height, greaterThanOrEqualTo(40));
      }
    });
  }

  testWidgets('no overflow on a 320 px wide screen', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 640);
    addTearDown(tester.view.reset);
    await _open(
      tester,
      MaterialApp(
        // The font used in tests is much wider than a real one
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: const TextScaler.linear(0.5)),
          child: child!,
        ),
        home: _launcher(),
      ),
    );
    expect(tester.takeException(), isNull);
  });

  test('every week of the year has 7 consecutive days', () {
    // Only meaningful in a time zone with daylight saving time, for example:
    // TZ=Europe/Paris flutter test
    final service = WeekDayService(
      settings: SettingsState(
        firstDate: DateTime(2026),
        lastDate: DateTime(2026, 12, 31),
        currentDate: DateTime(2026),
        selectableDay: null,
        selectableDayInWeek: null,
        selectableBitwiseOperator: BitwiseOperator.and,
      ),
    );
    DateTime week = DateTime(2026);
    for (int w = 0; w < 52; w++) {
      expect(service.getDay(week).map((e) => e.day), [
        for (int i = 0; i < 7; i++) DateTime(2026, 1, 1 + w * 7 + i),
      ]);
      week = service.getNextWeek(week);
    }
  });
}
