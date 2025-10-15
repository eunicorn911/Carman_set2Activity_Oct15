import 'package:flutter/material.dart';
final List<Map<String, String>> pets = [
  {'name': 'Jumong', 'type': 'Bull Dog'},
  {'name': 'Kylie', 'type': 'Chimpanzee'},
  {'name': 'Ampol', 'type': 'Labrador'},
  {'name': 'Brownie', 'type': 'Tiger'}
];

void main() {
  runApp(const PetAdoptionApp());
}

class PetAdoptionApp extends StatelessWidget {
  const PetAdoptionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pet Adoption List',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const PetListScreen(),
    );
  }
}

class PetListScreen extends StatelessWidget {
  const PetListScreen({super.key});

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Available Pets for Adoption'),
        backgroundColor: const Color.fromARGB(255, 247, 163, 247),
      ),
      body: ListView.builder(
        itemCount: pets.length, 
        itemBuilder: (context, index) {
          final pet = pets[index]; 

          return PetListItem(
            pet: pet,
            onTap: () {
              _showSnackBar(context, 'You selected ${pet['name']} – ${pet['type']}.');
            },
            onAdopt: () {
              _showSnackBar(context, 'You adopted ${pet['name']}!');
            },
          );
        },
      ),
    );
  }
}

class PetListItem extends StatelessWidget {
  final Map<String, String> pet;
  final VoidCallback onTap;
  final VoidCallback onAdopt;

  const PetListItem({
    super.key,
    required this.pet,
    required this.onTap,
    required this.onAdopt,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),
      child: ListTile(
        leading: const Icon(Icons.pets, color: Color.fromARGB(255, 252, 205, 135), size: 30),

        title: Text(
          pet['name'] ?? 'Unknown Name',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),

        subtitle: Text(pet['type'] ?? 'Unknown Type'),
        onTap: onTap,

        trailing: ElevatedButton(
          onPressed: onAdopt,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 180, 235, 118),
          ),
          child: const Text(
            'Adopt',
            style: TextStyle(color: Colors.white, fontSize: 14),
          ),
        ),
      ),
    );
  }
}