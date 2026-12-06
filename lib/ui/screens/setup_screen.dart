import 'package:flutter/material.dart';

import '../scope.dart';
import '../widgets/common.dart';
import '../widgets/panel.dart';

class SetupScreen extends StatefulWidget {
  const SetupScreen({super.key});

  @override
  State<SetupScreen> createState() => _SetupScreenState();
}

class _SetupScreenState extends State<SetupScreen> {
  int _step = 0;
  static const _steps = [
    (
      Icons.headphones_rounded,
      'Pair for listening',
      'Turn on your headphones, then pair them in Android Bluetooth settings. '
          'That connection carries your music. Return here when they are paired.',
    ),
    (
      Icons.bluetooth_connected_rounded,
      'Give Tonrail the controls',
      'Close the official headphone app first. Only one app can use the control link at a time. '
          'Tonrail uses a separate Bluetooth LE connection to change settings, not to play audio.',
    ),
    (
      Icons.tune_rounded,
      'Connect and make it yours',
      'Allow Nearby devices when Android asks. Older Android versions may also ask for location to scan. '
          'Keep the headphones switched on and nearby, then connect below.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final c = HeadsetScope.of(context);
    final t = Theme.of(context).textTheme;
    final s = Theme.of(context).colorScheme;
    final step = _steps[_step];
    return Scaffold(
      appBar: AppBar(title: const Text('Connection guide')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Text('Step ${_step + 1} of ${_steps.length}', style: t.labelLarge),
            const SizedBox(height: 16),
            LinearProgressIndicator(value: (_step + 1) / _steps.length, borderRadius: BorderRadius.circular(4)),
            const SizedBox(height: 32),
            AnimatedSwitcher(
              duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 220),
              child: Column(
                key: ValueKey(_step),
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(step.$1, size: 48, color: s.primary),
                  const SizedBox(height: 24),
                  Text(step.$2, style: t.headlineMedium),
                  const SizedBox(height: 16),
                  Text(step.$3, style: t.bodyLarge?.copyWith(color: s.onSurfaceVariant, height: 1.6)),
                ],
              ),
            ),
            const SizedBox(height: 32),
            if (_step == 2) ...[
              if (c.isReady)
                const ListTile(leading: Icon(Icons.check_circle_outline), title: Text('Your headphones are connected'))
              else
                const LinkBanner(padding: EdgeInsets.zero),
              const SizedBox(height: 16),
              const Text('Still not connecting?'),
              const SizedBox(height: 8),
              Text(
                'Check that your model is supported in the README. Turn the headphones off and on, '
                'check Bluetooth permissions, and close other control apps. '
                'Device > Diagnostics has a log you can include in a bug report.',
                style: t.bodyMedium?.copyWith(color: s.onSurfaceVariant),
              ),
              const SizedBox(height: 24),
            ],
            Row(
              children: [
                if (_step > 0) TextButton(onPressed: () => setState(() => _step--), child: const Text('Back')),
                const Spacer(),
                FilledButton(
                  onPressed: () async {
                    if (_step < 2) {
                      setState(() => _step++);
                    } else {
                      await c.dismissSetup();
                      if (context.mounted) Navigator.pop(context);
                    }
                  },
                  child: Text(_step < 2 ? 'Continue' : 'Done'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

void openSetupGuide(BuildContext context) {
  Navigator.push(context, MaterialPageRoute<void>(builder: (_) => const SetupScreen()));
}

class SetupInvitation extends StatelessWidget {
  const SetupInvitation({super.key});

  @override
  Widget build(BuildContext context) {
    final c = HeadsetScope.of(context);
    if (c.store.setupDismissed) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 0),
      child: Panel(
        child: ListTile(
          contentPadding: const EdgeInsets.fromLTRB(20, 8, 4, 8),
          title: const Text('New to Tonrail?'),
          subtitle: const Text('Pair, connect, and make it yours.'),
          onTap: () => openSetupGuide(context),
          trailing: IconButton(
            tooltip: 'Dismiss setup suggestion',
            onPressed: c.dismissSetup,
            icon: const Icon(Icons.close_rounded),
          ),
        ),
      ),
    );
  }
}
