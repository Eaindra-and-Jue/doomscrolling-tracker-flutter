import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ThemeModeController extends Notifier<ThemeMode> {
  @override
  ThemeMode build() => ThemeMode.system;

  void setMode(ThemeMode mode) => state = mode;
}

final themeModeProvider = NotifierProvider<ThemeModeController, ThemeMode>(
  ThemeModeController.new,
);

abstract final class StillwaterTypography {
  static const metric = TextStyle(
    fontFamily: 'Source Code Pro',
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 20 / 14,
    fontFeatures: [FontFeature.tabularFigures()],
  );

  static const metricSmall = TextStyle(
    fontFamily: 'Source Code Pro',
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 4 / 3,
    fontFeatures: [FontFeature.tabularFigures()],
  );
}

ThemeData buildAppTheme(Brightness brightness) {
  final isDark = brightness == Brightness.dark;
  final colorScheme =
      ColorScheme.fromSeed(
        seedColor: const Color(0xFF004369),
        brightness: brightness,
      ).copyWith(
        primary: isDark ? const Color(0xFF95CCFF) : const Color(0xFF004369),
        onPrimary: isDark ? const Color(0xFF003352) : Colors.white,
        primaryContainer: const Color(0xFF005B8D),
        onPrimaryContainer: const Color(0xFFA1D1FF),
        secondary: isDark ? const Color(0xFFF1B1F1) : const Color(0xFF804B83),
        onSecondary: isDark ? const Color(0xFF4D1C52) : Colors.white,
        secondaryContainer: isDark
            ? const Color(0xFF66336A)
            : const Color(0xFFFDBCFD),
        onSecondaryContainer: isDark
            ? const Color(0xFFDFA0DF)
            : const Color(0xFF7B467E),
        tertiary: isDark ? const Color(0xFFFFB77C) : const Color(0xFF633300),
        onTertiary: isDark ? const Color(0xFF4D2600) : Colors.white,
        tertiaryContainer: const Color(0xFF844703),
        onTertiaryContainer: const Color(0xFFFFBF8D),
        error: isDark ? const Color(0xFFFFB4AB) : const Color(0xFFBA1A1A),
        onError: isDark ? const Color(0xFF690005) : Colors.white,
        errorContainer: isDark
            ? const Color(0xFF93000A)
            : const Color(0xFFFFDAD6),
        onErrorContainer: isDark
            ? const Color(0xFFFFDAD6)
            : const Color(0xFF93000A),
        surface: isDark ? const Color(0xFF1C0F17) : const Color(0xFFFFF8F8),
        onSurface: isDark ? const Color(0xFFF5DCE6) : const Color(0xFF25171F),
        surfaceDim: isDark ? const Color(0xFF1C0F17) : const Color(0xFFECD3DE),
        surfaceBright: isDark
            ? const Color(0xFF45353D)
            : const Color(0xFFFFF8F8),
        surfaceContainerLowest: isDark ? const Color(0xFF170A11) : Colors.white,
        surfaceContainerLow: isDark
            ? const Color(0xFF25171F)
            : const Color(0xFFFFF0F5),
        surfaceContainer: isDark
            ? const Color(0xFF2A1B23)
            : const Color(0xFFFFE8F1),
        surfaceContainerHigh: isDark
            ? const Color(0xFF35262D)
            : const Color(0xFFFBE1EC),
        surfaceContainerHighest: isDark
            ? const Color(0xFF403038)
            : const Color(0xFFF5DCE6),
        onSurfaceVariant: isDark
            ? const Color(0xFFC0C7D0)
            : const Color(0xFF41474F),
        outline: isDark ? const Color(0xFF8B919A) : const Color(0xFF717880),
        outlineVariant: isDark
            ? const Color(0xFF41474F)
            : const Color(0xFFC0C7D0),
        inverseSurface: isDark
            ? const Color(0xFFF5DCE6)
            : const Color(0xFF3C2C34),
        onInverseSurface: isDark
            ? const Color(0xFF3C2C34)
            : const Color(0xFFFFECF3),
        inversePrimary: isDark
            ? const Color(0xFF156395)
            : const Color(0xFF95CCFF),
      );

  const display = 'Titan One';
  const body = 'Manrope';
  final textTheme =
      TextTheme(
        displayLarge: const TextStyle(
          fontFamily: display,
          fontSize: 40,
          height: 1.2,
        ),
        displayMedium: const TextStyle(
          fontFamily: display,
          fontSize: 36,
          height: 1.2,
        ),
        displaySmall: const TextStyle(
          fontFamily: display,
          fontSize: 32,
          height: 1.25,
        ),
        headlineLarge: const TextStyle(
          fontFamily: display,
          fontSize: 32,
          height: 1.25,
        ),
        headlineMedium: const TextStyle(
          fontFamily: body,
          fontSize: 24,
          fontWeight: FontWeight.w700,
          height: 4 / 3,
        ),
        headlineSmall: const TextStyle(
          fontFamily: body,
          fontSize: 22,
          fontWeight: FontWeight.w700,
          height: 30 / 22,
        ),
        titleLarge: const TextStyle(
          fontFamily: body,
          fontSize: 20,
          fontWeight: FontWeight.w600,
          height: 1.4,
        ),
        titleMedium: const TextStyle(
          fontFamily: body,
          fontSize: 16,
          fontWeight: FontWeight.w600,
          height: 1.5,
        ),
        titleSmall: const TextStyle(
          fontFamily: body,
          fontSize: 14,
          fontWeight: FontWeight.w600,
          height: 20 / 14,
        ),
        bodyLarge: const TextStyle(fontFamily: body, fontSize: 16, height: 1.5),
        bodyMedium: const TextStyle(
          fontFamily: body,
          fontSize: 14,
          height: 1.5,
        ),
        bodySmall: const TextStyle(
          fontFamily: body,
          fontSize: 12,
          height: 4 / 3,
        ),
        labelLarge: const TextStyle(
          fontFamily: body,
          fontSize: 14,
          fontWeight: FontWeight.w600,
          height: 20 / 14,
        ),
        labelMedium: const TextStyle(
          fontFamily: body,
          fontSize: 12,
          fontWeight: FontWeight.w600,
          height: 4 / 3,
        ),
        labelSmall: const TextStyle(
          fontFamily: body,
          fontSize: 11,
          fontWeight: FontWeight.w500,
          height: 16 / 11,
        ),
      ).apply(
        bodyColor: colorScheme.onSurface,
        displayColor: colorScheme.onSurface,
      );

  return ThemeData(
    useMaterial3: true,
    colorScheme: colorScheme,
    fontFamily: body,
    textTheme: textTheme,
    scaffoldBackgroundColor: colorScheme.surface,
    appBarTheme: AppBarTheme(
      backgroundColor: colorScheme.surface,
      foregroundColor: colorScheme.onSurface,
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: colorScheme.surfaceContainerLow,
      indicatorColor: colorScheme.primaryContainer,
    ),
    navigationRailTheme: NavigationRailThemeData(
      backgroundColor: colorScheme.surfaceContainerLow,
      indicatorColor: colorScheme.primaryContainer,
    ),
  );
}
