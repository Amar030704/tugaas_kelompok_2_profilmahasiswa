import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Kita simpan warna tema agar konsisten
    final Color themeColor = Colors.green;
    // Kita simpan gaya teks agar konsisten
    final TextStyle aTitleStyle = const TextStyle(
      fontSize: 32, // Sedikit lebih besar
      fontWeight: FontWeight.bold,
      color: Colors.black87, // Lebih soft dari hitam pekat
    );
    final TextStyle aSubtitleStyle = const TextStyle(
      fontSize: 18, // Sedikit lebih besar
      color: Colors.grey,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Halaman Utama'),
        backgroundColor: themeColor,
        foregroundColor: Colors.white,
        elevation: 4, // Tambah sedikit shadow di AppBar
      ),
      // Kita pakai Center agar semua elemen ada di tengah layar
      body: Center(
        // Kita kasih padding lebih besar biar tidak terlalu mepet
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          // Kita pakai Column untuk menumpuk widget ke bawah
          child: Column(
            // Susun di tengah-tengah layar (vertikal)
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              
              // 1. Ikon yang diperbagus dengan CircleAvatar
              CircleAvatar(
                radius: 50, // Radius lingkaran
                backgroundColor: themeColor.withOpacity(0.1), // Warna background soft
                child: Icon(
                  Icons.school, // Ikon topi toga
                  size: 60, // Ukuran ikon di dalam lingkaran
                  color: themeColor, // Samakan dengan warna tema
                ),
              ),
              const SizedBox(height: 24), // Kasih jarak

              // 2. Teks Judul
              Text(
                'Selamat Datang',
                style: aTitleStyle,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12), // Kasih jarak

              // 3. Teks Subjudul
              Text(
                'Aplikasi Profil Mahasiswa Sederhana',
                style: aSubtitleStyle,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 50), // Jarak lebih jauh ke tombol

              // 4. Tombol yang sudah diperbagus
              SizedBox(
                width: double.infinity, // Bikin tombol selebar layar (dikurangi padding)
                child: ElevatedButton.icon(
                  onPressed: () {
                    // Perintah untuk pindah ke rute '/profile'
                    Navigator.pushNamed(context, '/profile');
                  },
                  icon: const Icon(Icons.person_search_outlined), // Tambah ikon
                  label: const Text('Lihat Profil Mahasiswa'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: themeColor, // Warna tombol sama dengan AppBar
                    foregroundColor: Colors.white, // Warna teks & ikon tombol
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    textStyle: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold, // Teks tombol di-bold
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12), // Bikin sudutnya rounded
                    ),
                    elevation: 5, // Tambah shadow di tombol
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}