import 'package:flutter/material.dart';
import 'tokens.g.dart';

class AppTheme {
  const AppTheme._();

  static ThemeData light() => _build(brightness: Brightness.light);
  static ThemeData dark() => _build(brightness: Brightness.dark);

  static ThemeData _build({required Brightness brightness}) {
    final isDark = brightness == Brightness.dark;
    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: isDark ? OmeletTokens.colorDarkAccent : OmeletTokens.colorLightAccent,
      onPrimary: isDark ? OmeletTokens.colorDarkAccentForeground : OmeletTokens.colorLightAccentForeground,
      secondary: isDark ? OmeletTokens.colorDarkAccent : OmeletTokens.colorLightAccent,
      onSecondary: isDark ? OmeletTokens.colorDarkAccentForeground : OmeletTokens.colorLightAccentForeground,
      error: isDark ? OmeletTokens.colorDarkDestructive : OmeletTokens.colorLightDestructive,
      onError: isDark ? OmeletTokens.colorDarkDestructiveForeground : OmeletTokens.colorLightDestructiveForeground,
      surface: isDark ? OmeletTokens.colorDarkSurface : OmeletTokens.colorLightSurface,
      onSurface: isDark ? OmeletTokens.colorDarkForeground : OmeletTokens.colorLightForeground,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: isDark ? OmeletTokens.colorDarkBackground : OmeletTokens.colorLightBackground,
      textTheme: _buildTextTheme(isDark),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: isDark ? OmeletTokens.colorDarkSurfaceRaised : OmeletTokens.colorLightSurfaceRaised,
        contentTextStyle: TextStyle(
          color: isDark ? OmeletTokens.colorDarkForeground : OmeletTokens.colorLightForeground,
        ),
      ),
    );
  }

  static TextTheme _buildTextTheme(bool isDark) {
    final fg = isDark ? OmeletTokens.colorDarkForeground : OmeletTokens.colorLightForeground;
    return TextTheme(
      displayLarge: TextStyle(fontSize: OmeletTokens.typeDisplaySize.toDouble(), fontWeight: FontWeight.w700, color: fg),
      headlineLarge: TextStyle(fontSize: OmeletTokens.typeH1Size.toDouble(), fontWeight: FontWeight.w600, color: fg),
      headlineMedium: TextStyle(fontSize: OmeletTokens.typeH2Size.toDouble(), fontWeight: FontWeight.w600, color: fg),
      headlineSmall: TextStyle(fontSize: OmeletTokens.typeH3Size.toDouble(), fontWeight: FontWeight.w600, color: fg),
      bodyLarge: TextStyle(fontSize: OmeletTokens.typeBodySize.toDouble(), fontWeight: FontWeight.w400, color: fg),
      bodyMedium: TextStyle(fontSize: OmeletTokens.typeBodySmallSize.toDouble(), fontWeight: FontWeight.w400, color: fg),
      labelLarge: TextStyle(fontSize: OmeletTokens.typeLabelSize.toDouble(), fontWeight: FontWeight.w500, color: fg),
    );
  }
}
