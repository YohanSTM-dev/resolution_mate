import 'package:flutter/material.dart';

class ResolutionListScreen extends StatefulWidget {
  const ResolutionListScreen({super.key});

  @override
  State<ResolutionListScreen> createState() => _ResolutionListScreenState();
}

class _ResolutionListScreenState extends State<ResolutionListScreen> {
  // 1. LA MÉMOIRE (Nos données)
  List<Map<String, dynamic>> resolutions = [
    {"title": "Aller à la salle de sport", "isDone": false},
    {"title": "Apprendre à coder en Dart", "isDone": true},
  ];

  // 2. LA FONCTION POUR AJOUTER (La fenêtre de dialogue)
  void _openAddResolutionDialog() {
    String newResolutionTitle = "";

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Nouvelle Résolution'),
          content: TextField(
            autofocus: true,
            decoration: const InputDecoration(hintText: "Ex: Lire 10 pages par jour"),
            onChanged: (value) {
              newResolutionTitle = value;
            },
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Annuler
              },
              child: const Text('Annuler'),
            ),
            ElevatedButton(
              onPressed: () {
                if (newResolutionTitle.isNotEmpty) {
                  // On verifie si ca exite pas deja
                  bool exists = resolutions.any((res) => res["title"] == newResolutionTitle);
                  if(exists){
                    // si oui
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Cette résolution existe déjà !'),
                        backgroundColor: Colors.red,
                      ),
                    );
                  } else {
                  setState(() {
                    resolutions.add({
                      "title": newResolutionTitle,
                      "isDone": false,
                    });
                  });
                  Navigator.of(context).pop(); // Fermer et valider
                }
                }
              },
              child: const Text('Ajouter'),
            ),
          ],
        );
      },
    );
  }

  // 3. LE DESSIN (L'écran)
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes Résolutions 2025'),
        backgroundColor: Colors.deepPurple.shade100,
      ),
      
      // La liste des tâches
      body: ListView.builder(
        itemCount: resolutions.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: CheckboxListTile(
              title: Text(
                resolutions[index]['title'],
                style: TextStyle(
                  decoration: resolutions[index]['isDone'] 
                      ? TextDecoration.lineThrough 
                      : null,
                  color: resolutions[index]['isDone'] ? Colors.grey : Colors.black,
                ),
              ),
              value: resolutions[index]['isDone'],
              activeColor: Colors.deepPurple,
              onChanged: (bool? newValue) {
                setState(() {
                  resolutions[index]['isDone'] = newValue;
                });
              },
            ),
          );
        },
      ),

      // Le fameux bouton "+" (bien placé cette fois !)
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddResolutionDialog,
        backgroundColor: Colors.deepPurple,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}