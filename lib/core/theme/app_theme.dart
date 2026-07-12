import 'package:flutter/material.dart';

/// Tema utilitário do Solus_net.
///
/// Requisito não funcional (SOLUS.md #3): foco em leitura de dados e
/// inserção rápida, sem animações supérfluas no MVP. Por isso as
/// [PageTransitionsTheme] usam [FadeUpwardsPageTransitionsBuilder] em vez de
/// transições elaboradas, e [visualDensity] é compacto para telas densas de
/// dados (listas de clientes, propostas, kanban de instalação).
class AppTheme {
  AppTheme._();

  static const _seedColor = Color(0xFF2E7D32); // verde solar

  static ThemeData get light => _base(Brightness.light);
  static ThemeData get dark => _base(Brightness.dark);

  static ThemeData _base(Brightness brightness) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: _seedColor,
      brightness: brightness,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      visualDensity: VisualDensity.compact,
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.iOS: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.windows: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.macOS: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.linux: FadeUpwardsPageTransitionsBuilder(),
        },
      ),
      inputDecorationTheme: const InputDecorationTheme(
        border: OutlineInputBorder(),
        isDense: true,
      ),
      dataTableTheme: DataTableThemeData(
        headingRowColor: WidgetStateProperty.all(
          colorScheme.surfaceContainerHighest,
        ),
      ),
    );
  }
}
