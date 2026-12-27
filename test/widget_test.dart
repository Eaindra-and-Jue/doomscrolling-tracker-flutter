import 'package:doomscrolling_tracker_flutter/app/app.dart';
import 'package:doomscrolling_tracker_flutter/app/router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('navigates between features and updates Riverpod theme state', (
    tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: StillwaterApp()));
    expect(find.text('Your tracking starts here'), findsOneWidget);

    await tester.tap(find.text('View apps'));
    await tester.pumpAndSettle();
    expect(
      find.text(
        'Your apps will appear here once the application API is connected.',
      ),
      findsOneWidget,
    );

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(DropdownButton<ThemeMode>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Dark').last);
    await tester.pumpAndSettle();
    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.themeMode, ThemeMode.dark);
  });

  testWidgets('returns to Today from an unavailable route', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: StillwaterApp()));

    appRouter.go('/missing');
    await tester.pumpAndSettle();
    expect(find.text('Page unavailable'), findsOneWidget);

    await tester.tap(find.text('Go to Today'));
    await tester.pumpAndSettle();
    expect(find.text('Your tracking starts here'), findsOneWidget);
  });
}
