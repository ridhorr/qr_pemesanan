import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Diperlukan untuk Clipboard
import 'package:qr_flutter/qr_flutter.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF0F2F5), // Warna background lembut
      ),
      home: const QRCodePage(),
    );
  }
}

class QRCodePage extends StatelessWidget {
  const QRCodePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Simpan link dalam satu variabel agar mudah digunakan kembali
    const String qrLink = 'https://blueviolet-mandrill-961911.hostingersite.com/login.php?status=logout';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kode QR untuk Login'),
        elevation: 0, // Menghilangkan bayangan app bar
      ),
      body: Center(
        child: SingleChildScrollView( // Agar bisa di-scroll di layar kecil
          padding: const EdgeInsets.all(24.0),
          child: Card(
            elevation: 5.0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15.0),
            ),
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: Column(
                mainAxisSize: MainAxisSize.min, // Membuat Column sesuai ukuran konten
                children: [
                  const Text(
                    'Pindai Kode QR di Bawah Ini',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 20.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 24.0),
                  // Widget untuk menampilkan QR Code
                  QrImageView(
                    data: qrLink,
                    version: QrVersions.auto,
                    size: 220.0,
                    gapless: false, // Memberi sedikit border putih
                  ),
                  const SizedBox(height: 24.0),
                  // Teks pemisah
                  const Text(
                    'Jika tidak bisa memindai:',
                    style: TextStyle(color: Colors.black54),
                  ),
                  const SizedBox(height: 8.0),
                  // Widget untuk menampilkan link yang bisa disalin
                  InkWell(
                    onTap: () {
                      Clipboard.setData(const ClipboardData(text: qrLink));
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Link berhasil disalin ke clipboard!'),
                        ),
                      );
                    },
                    borderRadius: BorderRadius.circular(8.0),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                      child: Text(
                        qrLink,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.blue,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}