import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'provider/notes_provider.dart';
import 'screen/logo.dart';

void main() {
  runApp(const NotesApp());
}

class NotesApp extends StatelessWidget {
  const NotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => NotesProvider()..load(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: const Color(0xFF1F1F1F),
        ),
        home: const LogoScreen(),
      ),
    );
  }
}
