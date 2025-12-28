import 'package:flutter/material.dart';
import 'resolution_list_screen.dart'; // On importe ton fichier de liste

void main() {
  runApp(const ResolutionMateApp());
}

class ResolutionMateApp extends StatelessWidget {
  const ResolutionMateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Resolution Mate',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        useMaterial3: true,
      ),
      home: const ResolutionListScreen(), // On affiche l'écran de liste au démarrage
    );
  }
}