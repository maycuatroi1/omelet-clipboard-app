import 'package:flutter/material.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const OmeletClipboardApp());
}

class OmeletClipboardApp extends StatelessWidget {
  const OmeletClipboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Omelet Clipboard',
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.system,
      home: const Scaffold(
        body: Center(
          child: Text('Omelet Clipboard'),
        ),
      ),
    );
  }
}
