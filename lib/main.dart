import 'package:flutter/material.dart';

import 'models/user_model.dart';

void main() {
  final Map<String, dynamic> jsonResponse = {'name': 'Budi Santoso', 'age': 22};
  final UserModel user = UserModel.fromJson(jsonResponse);

  debugPrint('=== HASIL DESERIALIZATION ===');
  debugPrint('Nama: ${user.name}');
  debugPrint('ID: ${user.id}');
  debugPrint('Email: ${user.email}');
  debugPrint('Umur: ${user.age}');
  debugPrint('Status aktif: ${user.isActive}');

  final Map<String, dynamic> convertedJson = user.toJson();

  debugPrint('=== HASIL SERIALIZATION ===');
  debugPrint('To JSON: $convertedJson');

  runApp(MyApp(user: user));
}

class MyApp extends StatelessWidget {
  final UserModel user;

  const MyApp({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'User Model Test',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Pengujian UserModel'),
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Hasil Konversi JSON ke Objek',
                style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24),
              Text('Nama: ${user.name}'),
              Text('ID: ${user.id}'),
              Text('Email: ${user.email ?? "Tidak tersedia"}'),
              Text('Umur: ${user.age} tahun'),
              Text('Status: ${user.isActive ? "Aktif" : "Tidak aktif"}'),
              const SizedBox(height: 24),
              const Text(
                'Objek berhasil dikonversi kembali ke JSON.',
                style: TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
