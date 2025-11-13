// --- ContactPage.dart ---

import 'package:flutter/material.dart';

// 1. CLASS MODEL DATA KONTAK
class Contact {
  final String name;
  final String phone;
  final String email;

  // PENTING: JADIKAN KONSTRUKTOR MODEL INI 'const'
  const Contact({required this.name, required this.phone, required this.email});
}

class ContactPage extends StatelessWidget {
  // JADIKAN KONSTRUKTOR WIDGET INI 'const' KEMBALI
  const ContactPage({super.key});

  // Data Statis Kontak
  // PENTING: JADIKAN LIST INI 'const'
  final List<Contact> _contacts = const [ 
    // PENTING: TAMBAHKAN 'const' DI SETIAP PANGGILAN OBJEK CONTACT
    const Contact(
        name: "Sandy Pratama",
        phone: "0812-3456-7890",
        email: "sandy.p@example.com"),
    const Contact(
        name: "Budi Santoso",
        phone: "0811-2233-4455",
        email: "budi.s@example.com"),
    const Contact(
        name: "Citra Dewi",
        phone: "0878-9012-3456",
        email: "citra.d@example.com"),
    const Contact(
        name: "Dedi Kurniawan",
        phone: "0857-1234-5678",
        email: "dedi.k@example.com"),
    const Contact(
        name: "Eka Purnama",
        phone: "0896-8765-4321",
        email: "eka.p@example.com"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Kontak Statis'),
      ),
      body: ListView.builder(
        itemCount: _contacts.length,
        itemBuilder: (context, index) {
          final contact = _contacts[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.teal,
                child: Text(
                  contact.name[0],
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
              title: Text(contact.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('${contact.phone}\n${contact.email}'),
              isThreeLine: true,
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Anda memilih: ${contact.name}')),
                );
              },
            ),
          );
        },
      ),
    );
  }
}