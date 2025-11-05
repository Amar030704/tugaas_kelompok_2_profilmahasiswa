import 'package:flutter/material.dart';
// Ini bagian yang diganti (import jalur relatif)
import 'home_page.dart';
import 'profile_page.dart';
import 'edit_profile_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tugas Profil Mahasiswa',
      
      initialRoute: '/', 
      
      // Daftar rute
      routes: {
        '/': (context) => const HomePage(), // Halaman 1
        '/profile': (context) => const ProfilePage(), // Halaman 2
        '/edit_profile': (context) => const EditProfilePage(), // Halaman 3
      },
    );
  }
}