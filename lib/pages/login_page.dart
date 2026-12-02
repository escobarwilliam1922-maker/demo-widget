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

  String _displayedUsername = '';
  String _displayedPassword = '';
  bool _isSubmitting = false;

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
      _isSubmitting = true;
    });

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_logged_in', true);
    await prefs.setString(
      'saved_username',
      username.isEmpty ? 'Mahasiswa' : username,
    );

    if (!mounted) return;
    setState(() {
      _isSubmitting = false;
    });

    Navigator.pushReplacementNamed(context, '/home');
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FB),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF071533),
        foregroundColor: Colors.white,
        title: const Text(
          'Portal Autentikasi • Tugas 4',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        actions: [
          TextButton.icon(
            onPressed: () => Navigator.pushReplacementNamed(context, '/'),
            icon: const Icon(
              Icons.sports_soccer,
              color: Color(0xFFFFC107),
              size: 18,
            ),
            label: const Text(
              'Splash',
              style: TextStyle(
                color: Color(0xFFFFC107),
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFF071533).withValues(alpha: 0.08),
              const Color(0xFFF3F6FB),
            ],
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Card(
                elevation: 4,
                shadowColor: Colors.black.withValues(alpha: 0.08),
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: BorderSide(color: colorScheme.outlineVariant),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const HeaderLogin(judul: 'Portal Login Mahasiswa'),
                      const SizedBox(height: 8),
                      Text(
                        'Masuk untuk menyimpan sesi aktif menggunakan SharedPreferences.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 13,
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 24),
                      InputField(
                        controller: _usernameController,
                        hint: 'NIM / Username',
                        icon: Icons.person,
                      ),
                      const SizedBox(height: 16),
                      InputField(
                        controller: _passwordController,
                        hint: 'Password',
                        icon: Icons.lock,
                        isPassword: true,
                      ),
                      const SizedBox(height: 22),
                      _isSubmitting
                          ? const Center(child: CircularProgressIndicator())
                          : TombolUtama(
                              label: 'Login & Simpan Sesi',
                              onPressed: _handleLogin,
                            ),
                      const SizedBox(height: 20),
                      KartuHasilLogin(
                        username: _displayedUsername,
                        password: _displayedPassword,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}