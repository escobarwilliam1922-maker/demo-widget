import 'package:flutter/material.dart';

class KartuHasilLogin extends StatelessWidget {
  final String username;
  final String password;

  const KartuHasilLogin({
    super.key,
    required this.username,
    required this.password,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Hasil Login:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const Divider(),
            Text("Username / NIM: $username"),
            Text("Password: $password"),
          ],
        ),
      ),
    );
  }
}