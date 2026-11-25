import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../widgets/header_login.dart';
import '../widgets/input_field.dart';
import '../widgets/tombol_utama.dart';
import '../widgets/kartu_hasil_login.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  String _displayedUsername = "";
  String _displayedPassword = "";

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    final username = _usernameController.text.trim();
    final password = _passwordController.text;

    setState(() {
      _displayedUsername = username;
      _displayedPassword = password;
    });

    // Simpan status sesi & username ke SharedPreferences
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_logged_in', true);
    await prefs.setString(
      'saved_username',
      username.isEmpty ? 'Mahasiswa' : username,
    );

    if (!mounted) return;

    // Navigasi ke Halaman Utama menggunakan Named Routing
    Navigator.pushReplacementNamed(context, '/home');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Halaman Login Mahasiswa")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const HeaderLogin(judul: "Portal Login Mahasiswa"),
            const SizedBox(height: 24),
            InputField(
              controller: _usernameController,
              hint: "NIM / Username",
              icon: Icons.person,
            ),
            const SizedBox(height: 16),
            InputField(
              controller: _passwordController,
              hint: "Password",
              icon: Icons.lock,
              isPassword: true,
            ),
            const SizedBox(height: 24),
            TombolUtama(
              label: "Login",
              onPressed: _handleLogin,
            ),
            const SizedBox(height: 24),
            KartuHasilLogin(
              username: _displayedUsername,
              password: _displayedPassword,
            ),
          ],
        ),
      ),
    );
  }
}