// Shared look for the whole app. Every screen pulls its colors from this
// one ColorScheme (generated from a single seed color), so changing the
// seed here re-colors the entire app consistently.
import 'package:flutter/material.dart';

final ThemeData appTheme = ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
);

// App bar used on every screen: solid primary color with the title centered,
// so the app has a clear header instead of plain text on the background.
AppBar buildAppBar(BuildContext context) {
  final scheme = Theme.of(context).colorScheme;
  return AppBar(
    title: const Text(
      'Calorie Tracker',
      style: TextStyle(fontWeight: FontWeight.bold),
    ),
    centerTitle: true,
    backgroundColor: scheme.primary,
    foregroundColor: scheme.onPrimary,
  );
}