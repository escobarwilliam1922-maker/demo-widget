import 'package:flutter/material.dart';

class HeaderLogin extends StatelessWidget {
  final String judul;

  const HeaderLogin({super.key, required this.judul});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Icon(Icons.school, size: 80, color: Colors.blue),
        const SizedBox(height: 16),
        Text(
          judul,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}