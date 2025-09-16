import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'color_schemes.dart';

final lightTheme =
    ThemeData(
      useMaterial3: true,
      colorScheme: kColorScheme,
      textTheme: GoogleFonts.latoTextTheme(),
    ).copyWith(
      // Scaffold background
      scaffoldBackgroundColor: kColorScheme.background,

      // AppBar
      appBarTheme: AppBarTheme(
        backgroundColor: kColorScheme.primary,
        foregroundColor: kColorScheme.onPrimary,
        centerTitle: true,
        elevation: 0,
      ),

      // Buttons
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: kColorScheme.primary,
          foregroundColor: kColorScheme.onPrimary,
          disabledBackgroundColor: kColorScheme.primary.withOpacity(0.3),
          disabledForegroundColor: kColorScheme.onPrimary.withOpacity(0.5),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: kColorScheme.primaryContainer,
          foregroundColor: kColorScheme.onPrimaryContainer,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: kColorScheme.primary,
          side: BorderSide(color: kColorScheme.primary, width: 1.2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: ButtonStyle(
          foregroundColor: MaterialStatePropertyAll(kColorScheme.primary),
        ),
      ),

      // FAB
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: kColorScheme.primary,
        foregroundColor: kColorScheme.onPrimary,
      ),

      // Cards

      // Inputs
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: kColorScheme.surface,
        labelStyle: TextStyle(color: kColorScheme.onSurface),
        hintStyle: TextStyle(color: kColorScheme.onSurface.withOpacity(0.7)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: kColorScheme.primary.withOpacity(0.3)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: kColorScheme.primary, width: 1.5),
        ),
      ),

      // Snackbars
      snackBarTheme: SnackBarThemeData(
        backgroundColor: kColorScheme.primary,
        contentTextStyle: TextStyle(color: kColorScheme.onPrimary),
        actionTextColor: kColorScheme.onPrimary,
        behavior: SnackBarBehavior.floating,
        dismissDirection: DismissDirection.down,
      ),

      // Icons
    );

// ---------- DARK THEME ----------
final darkTheme =
    ThemeData(
      useMaterial3: true,
      colorScheme: kDarkColorScheme,
      textTheme: GoogleFonts.latoTextTheme(),

    ).copyWith(
      // Scaffold background
      scaffoldBackgroundColor: kDarkColorScheme.background,

      // AppBar
      appBarTheme: AppBarTheme(
        backgroundColor: kDarkColorScheme.primary,
        foregroundColor: kDarkColorScheme.onPrimary,
        centerTitle: true,
        elevation: 0,
      ),

      // Buttons
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: kDarkColorScheme.primary,
          foregroundColor: kDarkColorScheme.onPrimary,
          disabledBackgroundColor: kDarkColorScheme.primary.withOpacity(0.3),
          disabledForegroundColor: kDarkColorScheme.onPrimary.withOpacity(0.5),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: kDarkColorScheme.primaryContainer,
          foregroundColor: kDarkColorScheme.onPrimaryContainer,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: kDarkColorScheme.onSurface,
          side: BorderSide(color: kDarkColorScheme.onSurface.withOpacity(0.7)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: ButtonStyle(
          foregroundColor: MaterialStatePropertyAll(kDarkColorScheme.onPrimary),
        ),
      ),

      // FAB
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: kDarkColorScheme.primary,
        foregroundColor: kDarkColorScheme.onPrimary,
      ),

      // Cards

      // Inputs
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: kDarkColorScheme.surface,
        labelStyle: TextStyle(color: kDarkColorScheme.onSurface),
        hintStyle: TextStyle(
          color: kDarkColorScheme.onSurface.withOpacity(0.7),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: kDarkColorScheme.onSurface.withOpacity(0.3),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: kDarkColorScheme.primary, width: 1.5),
        ),
      ),

      // Snack bar
      snackBarTheme: SnackBarThemeData(
        backgroundColor: kDarkColorScheme.primary,
        contentTextStyle: TextStyle(color: kDarkColorScheme.onPrimary),
        actionTextColor: kDarkColorScheme.onPrimary,
        behavior: SnackBarBehavior.floating,
        dismissDirection: DismissDirection.down,
      ),

      // Icons
    );
