import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/note_provider.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const NotasApp());
}

class NotasApp extends StatelessWidget {
  const NotasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => NoteProvider(),
      child: MaterialApp(
        title: 'Notas Rápidas',
theme: ThemeData(
  useMaterial3: true,
  colorSchemeSeed: Colors.teal, // Color más moderno
),

        home: const HomeScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
