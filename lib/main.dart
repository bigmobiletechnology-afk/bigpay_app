import 'package:flutter/material.dart';
import 'theme/app_colors.dart';
import 'evaluacion/evaluacion_page.dart';

void main() {
  runApp(const BigPayApp());
}

class BigPayApp extends StatelessWidget {
  const BigPayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BigPay',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background,
        primaryColor: AppColors.primary,
      ),

      home: const EvaluacionPage(),
    );
  }
}