import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../data/preset_exchange.dart';
import '../../protocol/commands.dart';
import '../scope.dart';
import '../widgets/panel.dart';

void openPresetTransfer(BuildContext context, {EqPreset? preset}) {
  Navigator.push(context, MaterialPageRoute<void>(builder: (_) => PresetTransferScreen(preset: preset)));
}

class PresetTransferScreen extends StatefulWidget {
  const PresetTransferScreen({super.key, this.preset});
  final EqPreset? preset;

  @override
  State<PresetTransferScreen> createState() => _PresetTransferScreenState();
}

class _PresetTransferScreenState extends State<PresetTransferScreen> {
  final _text = TextEditingController();
  String? _error;
  bool _saving = false;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _copy(List<EqPreset> presets) async {
    try {
      await Clipboard.setData(ClipboardData(text: PresetExchange.encode(presets)));
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Backup copied. Paste it into a file or message to keep it.')));
    } on PlatformException {
      if (mounted) setState(() => _error = 'Could not copy the backup. Please try again.');
    }
  }

  Future<void> _import() async {
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      final count = await HeadsetScope.read(context).importPresets(_text.text);
      if (!mounted) return;
      _text.clear();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Imported $count ${count == 1 ? 'preset' : 'presets'}. Your current sound is unchanged.'),
        ),
      );
    } on FormatException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } on StateError {
      if (mounted) setState(() => _error = 'Could not save the presets. Your library was not changed.');
    } on PlatformException {
      if (mounted) setState(() => _error = 'Storage is unavailable. Try importing again.');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = HeadsetScope.of(context);
    final t = Theme.of(context).textTheme;
    final s = Theme.of(context).colorScheme;
    final presets = widget.preset == null ? c.userPresets : [widget.preset!];
    return Scaffold(
      appBar: AppBar(title: const Text('Preset backup & sharing')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
          children: [
            Text('Good sound travels.', style: t.headlineMedium),
            const SizedBox(height: 12),
            Text(
              'Keep a copy of your custom presets or send them to another Tonrail user. '
              'No account, upload, or headphone connection needed.',
              style: t.bodyLarge?.copyWith(color: s.onSurfaceVariant),
            ),
            PanelSection(
              legend: 'Export',
              padding: const EdgeInsets.only(top: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    presets.isEmpty
                        ? 'Save a custom preset in Sound before exporting.'
                        : '${presets.length} custom ${presets.length == 1 ? 'preset' : 'presets'} ready to copy.',
                  ),
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    onPressed: presets.isEmpty ? null : () => _copy(presets),
                    icon: const Icon(Icons.copy_all_rounded),
                    label: const Text('Copy backup'),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Paste the JSON text into a note, file, or message. The clipboard is temporary, not a backup.',
                    style: t.bodySmall?.copyWith(color: s.onSurfaceVariant),
                  ),
                ],
              ),
            ),
            PanelSection(
              legend: 'Import',
              padding: const EdgeInsets.only(top: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Adds new copies without replacing existing presets or applying any EQ. Built-in tunings are already included in Tonrail.',
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _text,
                    minLines: 4,
                    maxLines: 8,
                    maxLength: PresetExchange.maxLength,
                    enabled: !_saving,
                    decoration: const InputDecoration(
                      labelText: 'Preset backup text',
                      hintText: 'Paste Tonrail JSON here',
                      counterText: '',
                    ),
                    onChanged: (_) {
                      if (_error != null) setState(() => _error = null);
                    },
                  ),
                  if (_error != null)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Semantics(
                        liveRegion: true,
                        child: Text(_error!, style: t.bodyMedium?.copyWith(color: s.error)),
                      ),
                    ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: _saving ? null : _import,
                    icon: const Icon(Icons.download_rounded),
                    label: Text(_saving ? 'Importing...' : 'Import presets'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
