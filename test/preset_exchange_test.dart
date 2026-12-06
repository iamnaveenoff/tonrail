import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:tonrail/data/preset_exchange.dart';
import 'package:tonrail/protocol/commands.dart';

void main() {
  final preset = EqPreset(id: 'local', name: 'Evening', bands: Eq.flatBands());

  test('custom preset backup round-trips without local IDs or factory tunings', () {
    final encoded = PresetExchange.encode([preset, Eq.factoryPresets.first]);
    final decoded = PresetExchange.decode(encoded, idPrefix: 'imported');
    expect(decoded.single.name, 'Evening');
    expect(decoded.single.id, 'imported-0');
    expect(decoded.single.factory, isFalse);
    expect(decoded.single.bands.map((b) => b.toJson()), preset.bands.map((b) => b.toJson()));
    expect(encoded, isNot(contains('"id"')));
  });

  test('invalid version, shape, oversized data and unsafe EQ values are rejected', () {
    final valid = jsonDecode(PresetExchange.encode([preset])) as Map<String, dynamic>;
    for (final text in [
      'not JSON',
      jsonEncode({...valid, 'version': 2}),
      jsonEncode({...valid, 'presets': []}),
      ' ' * (PresetExchange.maxLength + 1),
      for (final badBand in [
        {'f': 60, 'g': 9, 'q': .4},
        {'f': 60, 'g': 0, 'q': 0},
        {'f': 61, 'g': 0, 'q': .4},
        {'f': 60, 'g': 0, 'q': .4, 't': 9},
        {'f': 60, 'g': 'loud', 'q': .4},
      ])
        jsonEncode({
          ...valid,
          'presets': [
            {
              'name': 'Bad',
              'bands': [badBand, ...preset.bands.skip(1).map((b) => b.toJson())],
            },
          ],
        }),
    ]) {
      expect(
        () => PresetExchange.decode(text, idPrefix: 'i'),
        throwsFormatException,
        reason: text.substring(0, text.length.clamp(0, 80)),
      );
    }
  });
}
