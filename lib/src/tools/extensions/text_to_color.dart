import 'dart:math';

import 'package:material_ui/material_ui.dart';

/// Turns a text into a stable, well distributed color.
///
/// The color is derived from a FNV-1a hash of the text, so the same text
/// always produces the same color, while different texts are spread across
/// the whole hue wheel.
class TextToColor {
  /// Kept for backward compatibility; color generation is deterministic.
  static Random rand = Random();

  TextToColor._();

  static const int _fnvOffset = 0x811C9DC5;
  static const int _fnvPrime = 0x01000193;

  /// 31-bit FNV-1a hash, so the result is always positive.
  static int _getInt(String? str) {
    int hash = _fnvOffset;
    for (final int codeUnit in (str ?? '').codeUnits) {
      hash ^= codeUnit;
      hash = (hash * _fnvPrime) & 0x7FFFFFFF;
    }
    return hash;
  }

  static int toIntColor(String? str) => toColor(str).toARGB32();

  /// A vivid color for [str].
  ///
  /// Hue covers the full wheel; saturation and lightness stay in a range
  /// that reads well with white text on top.
  static Color toColor(String? str) {
    final int hash = _getInt(str);
    final double hue = (hash % 360).toDouble();
    final double saturation = 0.55 + ((hash >> 9) % 30) / 100; // 0.55 - 0.84
    final double lightness = 0.35 + ((hash >> 15) % 12) / 100; // 0.35 - 0.46
    return HSLColor.fromAHSL(1, hue, saturation, lightness).toColor();
  }
}
