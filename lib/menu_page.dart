import 'package:flutter/material.dart';
import 'generate_qr.dart';
import 'scan_qr.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Flutter QR Code"),
        centerTitle: true,
      ), // AppBar
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.qr_code_2,
                size: 100,
                color: Colors.blue,
              ), // Icon
              const SizedBox(height: 16),
              const Text(
                "Pilih menu di bawah ini",
                style: TextStyle(fontSize: 18),
              ), // Text
              const SizedBox(height: 32),

              // Tombol menuju halaman Generate QR Code
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const GenerateQRCodePage(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.qr_code),
                  label: const Text(
                    "Generate QR Code",
                    style: TextStyle(fontSize: 16),
                  ),
                ), // ElevatedButton.icon
              ), // SizedBox
              const SizedBox(height: 16),

              // Tombol menuju halaman Scan QR Code
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ScanQRPage(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.camera_alt),
                  label: const Text(
                    "Scan QR Code",
                    style: TextStyle(fontSize: 16),
                  ),
                ), // ElevatedButton.icon
              ), // SizedBox
            ],
          ), // Column
        ), // Padding
      ), // Center
    ); // Scaffold
  }
}