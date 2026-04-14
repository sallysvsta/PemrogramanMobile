import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Seli',
      theme: ThemeData(
        // Seed diubah biar beda sedikit
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Menu Layout Demo')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              child: const Text('Stateful (Ganti Warna)'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const GantiWarnaPage()),
                );
              },
            ),
            ElevatedButton(
              child: const Text('Single Child View'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SingleChildExample()),
                );
              },
            ),
            ElevatedButton(
              child: const Text('Column Example'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ColumnExample()),
                );
              },
            ),
            ElevatedButton(
              child: const Text('Stack Example'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const StackExample()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class GantiWarnaPage extends StatefulWidget {
  const GantiWarnaPage({super.key});

  @override
  State<GantiWarnaPage> createState() => _GantiWarnaPageState();
}

class _GantiWarnaPageState extends State<GantiWarnaPage> {
  bool _isMint = true;

  void _ubahWarna() {
    setState(() {
      _isMint = !_isMint;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _isMint ? Colors.teal[100] : Colors.orange[100],
      appBar: AppBar(
        title: const Text('Ganti Warna Background'),
        backgroundColor: _isMint ? Colors.teal : Colors.orange,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _isMint ? 'Warna Mint' : 'Warna Orange',
              style: TextStyle(
                fontSize: 24,
                color: _isMint ? Colors.teal[900] : Colors.orange[900],
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _ubahWarna,
              child: const Text('Klik untuk Ubah'),
            ),
          ],
        ),
      ),
    );
  }
}

class SingleChildExample extends StatelessWidget {
  const SingleChildExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Single Child')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(8.0),
          child: Text(
            'Hello dari Flutter!',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}

class ColumnExample extends StatelessWidget {
  const ColumnExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contoh Column')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Text('Ini teks pertama'),
          SizedBox(height: 8),
          Text('Ini teks kedua'),
        ],
      ),
    );
  }
}

class StackExample extends StatelessWidget {
  const StackExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contoh Stack')),
      body: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(width: 200, height: 200, color: Colors.teal),
            Container(width: 150, height: 150, color: Colors.tealAccent),
            const Text(
              'Stack!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}