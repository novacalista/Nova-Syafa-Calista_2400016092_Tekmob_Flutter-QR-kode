import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class GenerateQRCodePage extends StatefulWidget {
  const GenerateQRCodePage({super.key});

  @override
  State<GenerateQRCodePage> createState() => _GenerateQRCodePageState();
}

class _GenerateQRCodePageState extends State<GenerateQRCodePage> {
  final TextEditingController _controller =
      TextEditingController(text: "https://is.uad.ac.id");
  String data = "https://is.uad.ac.id";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Generate QR Code")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: "Masukkan data / tautan",
                border: OutlineInputBorder(),
              ),
            ), // TextField
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  data = _controller.text.isEmpty
                      ? "https://is.uad.ac.id"
                      : _controller.text;
                });
              },
              child: const Text("Buat QR Code"),
            ), // ElevatedButton
            const SizedBox(height: 32),
            Center(
              child: QrImageView(
                data: data,
                version: QrVersions.auto,
                size: 250,
              ), // QrImageView
            ), // Center
          ],
        ), // Column
      ), // Padding
    ); // Scaffold
  }
}