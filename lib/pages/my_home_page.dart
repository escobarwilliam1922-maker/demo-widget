import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../widgets/input_field.dart';
import '../widgets/tombol_utama.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController _namaController = TextEditingController();
  String _namaMahasiswa = "Mahasiswa";
  String _usernameSesi = "";

  @override
  void initState() {
    super.initState();
    _muatSesi();
  }

  Future<void> _muatSesi() async {
    final prefs = await SharedPreferences.getInstance();
    final tersimpanNama = prefs.getString('saved_nama');
    final tersimpanUsername = prefs.getString('saved_username') ?? "";

    if (!mounted) return;
    setState(() {
      _usernameSesi = tersimpanUsername;
      if (tersimpanNama != null && tersimpanNama.isNotEmpty) {
        _namaMahasiswa = tersimpanNama;
      } else if (tersimpanUsername.isNotEmpty) {
        _namaMahasiswa = tersimpanUsername;
      }
    });
  }

  Future<void> _ubahNama() async {
    final namaBaru = _namaController.text.trim().isNotEmpty
        ? _namaController.text.trim()
        : "Mahasiswa";

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('saved_nama', namaBaru);

    if (!mounted) return;
    setState(() {
      _namaMahasiswa = namaBaru;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Nama tersimpan di sesi SharedPreferences"),
      ),
    );
  }

  Future<void> _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_logged_in', false);
    await prefs.remove('saved_username');
    await prefs.remove('saved_nama');

    if (!mounted) return;
    Navigator.pushReplacementNamed(context, '/login');
  }

  @override
  void dispose() {
    _namaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard Mahasiswa"),
        actions: [
          IconButton(
            onPressed: _logout,
            tooltip: "Logout",
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Kartu profil & sesi aktif
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    colorScheme.primaryContainer,
                    colorScheme.secondaryContainer,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 48,
                    backgroundImage: NetworkImage(
                      'https://picsum.photos/200',
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    "Selamat Datang, $_namaMahasiswa!",
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (_usernameSesi.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Chip(
                      avatar: const Icon(Icons.verified_user, size: 18),
                      label: Text("Sesi Aktif: $_usernameSesi"),
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Menggunakan ulang InputField untuk Ganti Nama
            InputField(
              controller: _namaController,
              hint: "Masukkan Nama Mahasiswa Baru",
              icon: Icons.edit,
            ),
            const SizedBox(height: 16),

            // Menggunakan ulang TombolUtama untuk Aksi Ganti Nama
            TombolUtama(
              label: "Ganti Nama",
              onPressed: _ubahNama,
            ),
            const SizedBox(height: 12),

            // Tombol Logout dengan Named Routing
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: _logout,
                icon: const Icon(Icons.logout),
                label: const Text("Logout & Hapus Sesi"),
              ),
            ),

            const SizedBox(height: 28),

            // Daftar Komponen Tugas 4
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Daftar Komponen Tugas 4:",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 8),
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0),
                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(Icons.check_circle, color: Colors.green),
                      title: Text("Splash Screen Arema FC (eFootball Style)"),
                    ),
                    ListTile(
                      leading: Icon(Icons.check_circle, color: Colors.green),
                      title: Text("Named Routing (/, /login, /home)"),
                    ),
                    ListTile(
                      leading: Icon(Icons.check_circle, color: Colors.green),
                      title: Text("Manajemen Sesi SharedPreferences"),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}