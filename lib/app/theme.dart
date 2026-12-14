import 'package:material_ui/material_ui.dart';

const _seedColor = Color.fromARGB(255, 97, 6, 255);

ThemeData buildTheme(Brightness brightness) {
  return ThemeData(
    colorScheme: .fromSeed(seedColor: _seedColor, brightness: brightness),
  );
}
