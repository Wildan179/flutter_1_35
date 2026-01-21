import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController input1 = TextEditingController();
  TextEditingController input2 = TextEditingController();
  String hasil = "0";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Penjumlahan Flutter")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: input1,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Input 1"),
            ),
            TextField(
              controller: input2,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Input 2"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  int a = int.tryParse(input1.text) ?? 0;
                  int b = int.tryParse(input2.text) ?? 0;
                  hasil = (a + b).toString();
                });
              },
              child: const Text("Hitung"),
            ),
            const SizedBox(height: 20),
            Text(
              "Hasil: $hasil",
              style: const TextStyle(fontSize: 24),
            ),
          ],
        ),
      ),
    );
  }
}
