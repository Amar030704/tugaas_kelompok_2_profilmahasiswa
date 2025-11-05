import 'package:flutter/material.dart';

class EditProfilePage extends StatelessWidget {
  const EditProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Profil'),
        backgroundColor: Colors.orange, // Warna AppBar Halaman Edit
        foregroundColor: Colors.white,
      ),
      // Kita gunakan ListView agar jika kontennya panjang, bisa di-scroll
      // ListView juga dibahas di PPT 
      body: ListView(
        // Kita beri padding (jarak tepi)
        padding: const EdgeInsets.all(20.0),
        children: [
          
          // 1. TAMBAHAN: Teks Petunjuk
          const Text(
            'Silakan perbarui informasi Anda di bawah ini.',
            style: TextStyle(fontSize: 16, color: Colors.black54),
          ),
          const SizedBox(height: 25), // Jarak

          // 2. TAMBAHAN: Bidang "Nama" (Palsu)
          // Kita pakai Row untuk menyejajarkan Ikon dan Teks 
          const Row(
            children: [
              Icon(Icons.person_outline, color: Colors.grey, size: 28),
              SizedBox(width: 15),
              // Teks ini seolah-olah adalah data yang sedang diedit
              Text(
                'kelompok 2',
                style: TextStyle(fontSize: 18),
              ),
            ],
          ),
          const Divider(height: 30), // Garis pemisah

          // 3. TAMBAHAN: Bidang "Email" (Palsu)
          const Row(
            children: [
              Icon(Icons.email_outlined, color: Colors.grey, size: 28),
              SizedBox(width: 15),
              Text(
                'kelompok2.mahasiswa@email.com',
                style: TextStyle(fontSize: 18),
              ),
            ],
          ),
          const Divider(height: 30), // Garis pemisah

          // 4. TAMBAHAN: Bidang "Telepon" (Palsu)
          const Row(
            children: [
              Icon(Icons.phone_outlined, color: Colors.grey, size: 28),
              SizedBox(width: 15),
              Text(
                '0812-3456-7890',
                style: TextStyle(fontSize: 18),
              ),
            ],
          ),
          const Divider(height: 30), // Garis pemisah

          const SizedBox(height: 30), // Jarak ekstra sebelum tombol

          // 5. Tombol Simpan (Sudah ada sebelumnya)
          ElevatedButton(
            onPressed: () {
              // Perintah untuk kembali ke halaman sebelumnya 
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange, // Samakan dengan AppBar
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 15),
            ),
            child: const Text(
              'Simpan & Kembali',
              style: TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}