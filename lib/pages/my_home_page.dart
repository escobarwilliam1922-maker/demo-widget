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
        _namaController.text = tersimpanNama;
      } else if (tersimpanUsername.isNotEmpty) {
        _namaMahasiswa = tersimpanUsername;
        _namaController.text = tersimpanUsername;
      }
    });
  }

  Future<void> _ubahNama() async {
    final input = _namaController.text.trim();
    final namaBaru = input.isNotEmpty ? input : "Mahasiswa";

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('saved_nama', namaBaru);

    if (!mounted) return;
    setState(() {
      _namaMahasiswa = namaBaru;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Nama & sesi berhasil diperbarui di SharedPreferences"),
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
      backgroundColor: const Color(0xFFF3F6FB),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF071533),
        foregroundColor: Colors.white,
        title: const Text(
          "Dashboard Mahasiswa",
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        actions: [
          IconButton(
            onPressed: () => Navigator.pushReplacementNamed(context, '/'),
            tooltip: "Lihat Splash Screen",
            icon: const Icon(Icons.sports_soccer, color: Color(0xFFFFC107)),
          ),
          IconButton(
            onPressed: _logout,
            tooltip: "Logout",
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Kartu profil & status sesi
                Container(
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFF071533),
                        Color(0xFF0055FF),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF0055FF).withValues(alpha: 0.22),
                        blurRadius: 16,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(3),
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFFFFC107),
                        ),
                        child: const CircleAvatar(
                          radius: 36,
                          backgroundColor: Color(0xFF0B1C3D),
                          child: Icon(
                            Icons.person,
                            size: 38,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(width: 18),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Selamat Datang, $_namaMahasiswa!",
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 6),
                            if (_usernameSesi.isNotEmpty)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.14),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  "Sesi Aktif: $_usernameSesi",
                                  style: const TextStyle(
                                    color: Color(0xFFFFC107),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Kartu pengaturan nama & sesi
                Card(
                  elevation: 2,
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                    side: BorderSide(color: colorScheme.outlineVariant),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Text(
                          "Perbarui Nama Profil (SharedPreferences)",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 14),
                        InputField(
                          controller: _namaController,
                          hint: "Masukkan Nama Mahasiswa Baru",
                          icon: Icons.edit,
                        ),
                        const SizedBox(height: 14),
                        TombolUtama(
                          label: "Simpan & Ganti Nama",
                          onPressed: _ubahNama,
                        ),
                        const SizedBox(height: 10),
                        OutlinedButton.icon(
                          onPressed: _logout,
                          icon: const Icon(Icons.logout),
                          label: const Text("Logout & Hapus Sesi"),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 13),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Daftar komponen Tugas 4
                Card(
                  elevation: 2,
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                    side: BorderSide(color: colorScheme.outlineVariant),
                  ),
                  child: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          child: Text(
                            "Ringkasan Fitur Tugas 4",
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        ListTile(
                          leading: Icon(Icons.check_circle, color: Colors.green),
                          title: Text("Splash Screen Arema FC (eFootball Style)"),
                          subtitle: Text("Tanpa gambar eksternal, transisi otomatis & tombol lanjut"),
                        ),
                        ListTile(
                          leading: Icon(Icons.check_circle, color: Colors.green),
                          title: Text("Named Routing (/, /login, /home, /page_a)"),
                          subtitle: Text("Navigasi antarhalaman terpusat di MaterialApp"),
                        ),
                        ListTile(
                          leading: Icon(Icons.check_circle, color: Colors.green),
                          title: Text("Manajemen Sesi SharedPreferences"),
                          subtitle: Text("Menyimpan & menghapus status login serta nama pengguna"),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}