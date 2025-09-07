import 'package:flutter/material.dart';

class ProfilScreen extends StatelessWidget {
  const ProfilScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Text('Ini halaman profil. Tambahin info user di sini.'),
        ),
      ),
    );
  }
}
