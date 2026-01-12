import 'package:flutter/material.dart';
import 'theme.dart';
import 'screens/main_screen.dart';

void main() {
  runApp(const VexEduApp());
}

class VexEduApp extends StatelessWidget {
  const VexEduApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'VexEdu',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: const MainScreen(),
    );
  }
}
