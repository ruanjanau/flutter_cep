import 'package:flutter/material.dart';

import 'src/app/core/theme/app_theme.dart';
import 'src/app/modules/views/home/home_page.dart';

void main() {
  runApp(const FlutterCepApp());
}

class FlutterCepApp extends StatelessWidget {
  const FlutterCepApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: const HomePage(),
    );
  }
}
