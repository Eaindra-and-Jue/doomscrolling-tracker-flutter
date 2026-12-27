import 'package:doomscrolling_tracker_flutter/app/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('uses the Stillwater palette in light and dark mode', () {
    final light = buildAppTheme(Brightness.light).colorScheme;
    final dark = buildAppTheme(Brightness.dark).colorScheme;

    expect(light.primary, const Color(0xFF004369));
    expect(light.secondary, const Color(0xFF804B83));
    expect(light.surface, const Color(0xFFFFF8F8));
    expect(light.onSurface, const Color(0xFF25171F));

    expect(dark.primary, const Color(0xFF95CCFF));
    expect(dark.secondary, const Color(0xFFF1B1F1));
    expect(dark.surface, const Color(0xFF1C0F17));
    expect(dark.onSurface, const Color(0xFFF5DCE6));
  });

  test('uses Stillwater fonts for display, body, and metrics', () {
    final theme = buildAppTheme(Brightness.light);

    expect(theme.textTheme.displayLarge?.fontFamily, 'Titan One');
    expect(theme.textTheme.headlineMedium?.fontFamily, 'Manrope');
    expect(theme.textTheme.bodyMedium?.fontFamily, 'Manrope');
    expect(StillwaterTypography.metric.fontFamily, 'Source Code Pro');
    expect(StillwaterTypography.metricSmall.fontFamily, 'Source Code Pro');
    expect(
      StillwaterTypography.metric.fontFeatures,
      contains(FontFeature.tabularFigures()),
    );
  });
}
