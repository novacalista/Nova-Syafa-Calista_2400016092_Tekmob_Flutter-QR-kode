import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ScanQRPage extends StatefulWidget {
  const ScanQRPage({super.key});

  @override
  State<ScanQRPage> createState() => _ScanQRPageState();
}

class _ScanQRPageState extends State<ScanQRPage> {
  String scannedResult = "Belum ada hasil";
  bool isScanned = false; // mencegah onDetect terpanggil berkali-kali

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Scan QR Code")),
      body: Column(
        children: [
          Expanded(
            child: MobileScanner(
              onDetect: (capture) {
                if (isScanned) return; // hindari duplikasi hasil
                final String? barcode = capture.barcodes.first.rawValue;
                if (barcode != null) {
                  setState(() {
                    scannedResult = barcode;
                    isScanned = true;
                  });
                }
              },
            ), // MobileScanner
          ), // Expanded
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: Colors.blue.shade50,
            child: Column(
              children: [
                Text(
                  "Hasil Scan:",
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ), // Text
                const SizedBox(height: 8),
                Text(
                  scannedResult,
                  style: const TextStyle(fontSize: 16),
                  textAlign: TextAlign.center,
                ), // Text
                const SizedBox(height: 12),
                if (isScanned)
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        scannedResult = "Belum ada hasil";
                        isScanned = false;
                      });
                    },
                    child: const Text("Scan Lagi"),
                  ), // ElevatedButton
              ],
            ), // Column
          ), // Container
        ],
      ), // Column
    ); // Scaffold
  }
}