import 'package:flutter/material.dart';
import 'screens/qr_generator_page.dart';

void main() {
  runApp(const QrFacilApp());
}

class QrFacilApp extends StatelessWidget {
  const QrFacilApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'QR Fácil',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF5B5FEF),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(),
        ),
      ),
      home: const QrGeneratorPage(),
    );
  }
}
