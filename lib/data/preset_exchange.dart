import 'dart:convert';

import '../protocol/commands.dart';

/// A versioned, local-only interchange format for custom EQ presets.
class PresetExchange {
  static const maxLength = 131072;
  static const maxPresets = 100;

  static String encode(List<EqPreset> presets) => const JsonEncoder.withIndent('  ').convert({
    'format': 'tonrail-presets',
    'version': 1,
    'presets': [
      for (final p in presets.where((p) => !p.factory))
        {'name': p.name, 'bands': p.bands.map((b) => b.toJson()).toList()},
    ],
  });

  static List<EqPreset> decode(String text, {required String idPrefix}) {
    if (text.length > maxLength) throw const FormatException('Backup is too large. Import up to 100 presets.');
    final Object? data = jsonDecode(text);
    if (data is! Map<String, dynamic> || data['format'] != 'tonrail-presets' || data['version'] != 1) {
      throw const FormatException('Use a Tonrail preset backup with version 1.');
    }
    final entries = data['presets'];
    if (entries is! List || entries.isEmpty || entries.length > maxPresets) {
      throw const FormatException('A backup must contain between 1 and 100 custom presets.');
    }
    final presets = <EqPreset>[];
    for (final entry in entries) {
      if (entry is! Map<String, dynamic>) throw const FormatException('Invalid preset entry.');
      final name = entry['name'];
      final rawBands = entry['bands'];
      if (name is! String || name.trim().isEmpty || name.trim().length > 40) {
        throw const FormatException('Each preset needs a name of 1 to 40 characters.');
      }
      if (rawBands is! List || rawBands.length != Eq.userFreqs.length) {
        throw FormatException('"$name" must have all 10 EQ bands.');
      }
      final bands = <EqBand>[];
      for (var i = 0; i < rawBands.length; i++) {
        final band = rawBands[i];
        if (band is! Map<String, dynamic>) throw FormatException('Invalid band in "$name".');
        final gain = band['g'];
        final q = band['q'];
        if (band['f'] != Eq.userFreqs[i] ||
            (band['t'] != null && band['t'] != 2) ||
            gain is! num ||
            !gain.isFinite ||
            gain < Eq.minGain ||
            gain > Eq.maxGain ||
            q is! num ||
            !q.isFinite ||
            q < 0.1 ||
            q > 20) {
          throw FormatException('Invalid EQ values in "$name". Gains must be between -8 and +8 dB.');
        }
        bands.add(EqBand(Eq.userFreqs[i], gain.toDouble(), q.toDouble()));
      }
      presets.add(EqPreset(id: '$idPrefix-${presets.length}', name: name.trim(), bands: bands));
    }
    return presets;
  }
}
