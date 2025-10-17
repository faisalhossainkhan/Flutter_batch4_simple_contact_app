import 'package:flutter/material.dart';

void main() {
  runApp(const ContactApp());
}

class ContactApp extends StatelessWidget {
  const ContactApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Simple Contact App',
      color: Colors.cyan,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.black87),
        useMaterial3: true,
      ),
      home: const ContactListPage(),
    );
  }
}



class ContactListPage extends StatelessWidget {
  const ContactListPage({super.key});

  final List<Map<String, String>> contacts = const [
    {'name': 'Kylian Mbappe', 'number': '+33 86 56 00 94'},
    {'name': 'Lamine Yamal', 'number': '+001 34 91 532109'},
    {'name': 'Christiano Ronaldo', 'number': '+351 22 040 4000'},
    {'name': 'Emiliano Martinez', 'number': '+54 8 382 133 4555'},
    {'name': 'Julian Alvarez', 'number': '+54 8 182 173 4675'},
    {'name': 'Wout Weghorst', 'number': '+31 20 5678901'},
    {'name': 'Steven Beghuis', 'number': '+31 20 5988702'},
    {'name': 'Kevin Debruyne', 'number': '+32 2 7773901'},
    {'name': 'Dani Olmo', 'number':'+001 34 91 432209'},
    {'name': 'Erlin Halland', 'number': '+47 90 870087'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.cyan,
      appBar: AppBar(
        backgroundColor: Colors.cyan,
        title: const Text('Contacts',
          style: TextStyle(
            color: Colors.black87, // Change text color
            fontSize: 30.0,      // Change font size
            fontWeight: FontWeight.bold, // Change font weight
            fontStyle: FontStyle.normal, // Apply italic style
            fontFamily: 'Roboto', // Use a custom font family (if declared in pubspec.yaml)
          ),),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          final contact = contacts[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.black12,
              child: Text(
                contact['name']![0],
                style: const TextStyle(color: Colors.white,fontWeight:FontWeight.bold),
              ),
            ),
            title: Text(
              contact['name']!,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(contact['number']!),
            trailing: const Icon(Icons.phone, color: Colors.black),
            
          );
        },
      ),
    );
  }
}
