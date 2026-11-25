import 'package:flutter/material.dart';
import 'package:flutter_application_1/page_a.dart';
import 'package:flutter_application_1/pages/splash_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo - Tugas 4',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      // Halaman pertama saat aplikasi dibuka adalah SplashPage (Arema FC eFootball style)
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashPage(),
        '/login': (context) => const LoginPage(title: 'Halaman Login'),
        '/home': (context) => const MyHomePage(title: 'Flutter Demo Home Page'),
        '/page_a': (context) => const PageA(),
      },
    );
  }
}

// ================= HARI INI / HOME PAGE =================
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;
  String _name = "";
  String _savedUsername = "";
  final TextEditingController _nameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadSession();
  }

  Future<void> _loadSession() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _savedUsername = prefs.getString('saved_username') ?? "";
    });
  }

  Future<void> _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_logged_in', false);
    await prefs.remove('saved_username');

    if (!mounted) return;
    Navigator.pushReplacementNamed(context, '/login');
  }

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  void _decrementCounter() {
    setState(() {
      _counter--;
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final displayTitle =
        _savedUsername.isNotEmpty ? '${widget.title} - $_savedUsername' : widget.title;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(displayTitle),
        actions: [
          IconButton(
            onPressed: _logout,
            tooltip: 'Logout',
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // --- TAMBAHAN GAMBAR YANG ANDA SUKA ---
              Image.network(
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcScpH9IrwEpYoO0wHa7W3ICeHeV2RgtWeZJFBbfGDeVdQ&s=10',
                width: 150,
                height: 150,
              ),
              const SizedBox(height: 10),
              // -------------------------------------
              if (_savedUsername.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text('Sesi aktif: $_savedUsername'),
                ),
              const Text('You have pushed the button this many times:'),
              Text(
                '$_counter',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: _incrementCounter,
                child: const Text("Increment"),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: _decrementCounter,
                child: const Text("Decrement"),
              ),
              const Divider(),
              const SizedBox(height: 10),
              const Text("Ganti Nama"),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: TextField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    hintText: "Input Nama",
                  ),
                ),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _name = _nameController.text;
                  });
                },
                child: const Text("Tampilkan Nama"),
              ),
              const SizedBox(height: 10),
              Text("Nama Saya $_name "),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _name = "";
                  });
                },
                child: const Text("Hapus Nama"),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/page_a');
                },
                child: const Text("Ke Page A"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ================= HALAMAN LOGIN =================
class LoginPage extends StatefulWidget {
  const LoginPage({super.key, required this.title});

  final String title;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  String _displayUsername = "";
  String _displayPassword = "";

  Future<void> _handleLogin() async {
    final username = _usernameController.text.trim();
    final password = _passwordController.text;

    setState(() {
      _displayUsername = username;
      _displayPassword = password;
    });

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_logged_in', true);
    await prefs.setString(
      'saved_username',
      username.isEmpty ? 'Pengguna' : username,
    );

    if (!mounted) return;
    Navigator.pushReplacementNamed(context, '/home');
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: TextField(
                  controller: _usernameController,
                  decoration: const InputDecoration(
                    hintText: "Username",
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: TextField(
                  controller: _passwordController,
                  decoration: const InputDecoration(
                    hintText: "Password",
                  ),
                  obscureText: true,
                ),
              ),
              const SizedBox(height: 15),
              ElevatedButton(
                onPressed: _handleLogin,
                child: const Text("Login"),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/home');
                },
                child: const Text("Lewati ke Home Page (Tanpa Login)"),
              ),
              const Divider(),
              const Text(
                "Hasil Login",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 5),
              Text("Username: $_displayUsername"),
              Text("Password: $_displayPassword"),
            ],
          ),
        ),
      ),
    );
  }
}import 'package:flutter/material.dart';
import 'package:flutter_application_1/page_a.dart';
import 'package:flutter_application_1/pages/splash_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo - Tugas 4',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      // Halaman pertama saat aplikasi dibuka adalah SplashPage (Arema FC eFootball style)
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashPage(),
        '/login': (context) => const LoginPage(title: 'Halaman Login'),
        '/home': (context) => const MyHomePage(title: 'Flutter Demo Home Page'),
        '/page_a': (context) => const PageA(),
      },
    );
  }
}

// ================= HARI INI / HOME PAGE =================
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;
  String _name = "";
  String _savedUsername = "";
  final TextEditingController _nameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadSession();
  }

  Future<void> _loadSession() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _savedUsername = prefs.getString('saved_username') ?? "";
    });
  }

  Future<void> _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_logged_in', false);
    await prefs.remove('saved_username');

    if (!mounted) return;
    Navigator.pushReplacementNamed(context, '/login');
  }

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  void _decrementCounter() {
    setState(() {
      _counter--;
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final displayTitle =
        _savedUsername.isNotEmpty ? '${widget.title} - $_savedUsername' : widget.title;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(displayTitle),
        actions: [
          IconButton(
            onPressed: _logout,
            tooltip: 'Logout',
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // --- TAMBAHAN GAMBAR YANG ANDA SUKA ---
              Image.network(
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcScpH9IrwEpYoO0wHa7W3ICeHeV2RgtWeZJFBbfGDeVdQ&s=10',
                width: 150,
                height: 150,
              ),
              const SizedBox(height: 10),
              // -------------------------------------
              if (_savedUsername.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text('Sesi aktif: $_savedUsername'),
                ),
              const Text('You have pushed the button this many times:'),
              Text(
                '$_counter',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: _incrementCounter,
                child: const Text("Increment"),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: _decrementCounter,
                child: const Text("Decrement"),
              ),
              const Divider(),
              const SizedBox(height: 10),
              const Text("Ganti Nama"),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: TextField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    hintText: "Input Nama",
                  ),
                ),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _name = _nameController.text;
                  });
                },
                child: const Text("Tampilkan Nama"),
              ),
              const SizedBox(height: 10),
              Text("Nama Saya $_name "),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _name = "";
                  });
                },
                child: const Text("Hapus Nama"),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/page_a');
                },
                child: const Text("Ke Page A"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ================= HALAMAN LOGIN =================
class LoginPage extends StatefulWidget {
  const LoginPage({super.key, required this.title});

  final String title;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  String _displayUsername = "";
  String _displayPassword = "";

  Future<void> _handleLogin() async {
    final username = _usernameController.text.trim();
    final password = _passwordController.text;

    setState(() {
      _displayUsername = username;
      _displayPassword = password;
    });

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_logged_in', true);
    await prefs.setString(
      'saved_username',
      username.isEmpty ? 'Pengguna' : username,
    );

    if (!mounted) return;
    Navigator.pushReplacementNamed(context, '/home');
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: TextField(
                  controller: _usernameController,
                  decoration: const InputDecoration(
                    hintText: "Username",
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: TextField(
                  controller: _passwordController,
                  decoration: const InputDecoration(
                    hintText: "Password",
                  ),
                  obscureText: true,
                ),
              ),
              const SizedBox(height: 15),
              ElevatedButton(
                onPressed: _handleLogin,
                child: const Text("Login"),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/home');
                },
                child: const Text("Lewati ke Home Page (Tanpa Login)"),
              ),
              const Divider(),
              const Text(
                "Hasil Login",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 5),
              Text("Username: $_displayUsername"),
              Text("Password: $_displayPassword"),
            ],
          ),
        ),
      ),
    );
  }
}