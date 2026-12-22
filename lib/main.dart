import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // ธีมกลาง ใช้ร่วมกันทุกหน้า
      theme: ThemeData(
        colorSchemeSeed: Colors.teal,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.teal,
            foregroundColor: Colors.white,
            minimumSize: const Size.fromHeight(56),
          ),
        ),
      ),
      home: const MenuPage(),
    );
  }
}

// หน้าเมนู (เริ่มต้นที่หน้านี้)
class MenuPage extends StatelessWidget {
  const MenuPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('เมนู')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Icon(Icons.calculate, size: 96, color: Colors.teal),
          const Text(
            'เลือกรูปที่ต้องการคำนวณ',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 20),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Calculate1Page()),
              );
            },
            icon: const Icon(Icons.change_history),
            label: const Text('พื้นที่สามเหลี่ยม'),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.push  (
                context,
                MaterialPageRoute(builder: (context) => const Calculate2Page()),
              );
            },
            icon: const Icon(Icons.square_foot),
            label: const Text('พื้นที่สามเหลี่ยมมุมฉาก'),
          ),
        ],
      ),
    );
  }
}

// กล่องแสดงผลลัพธ์ ใช้ทั้งสองหน้าคำนวณ
Widget resultCard(String detail, double area) {
  return Card(
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Text(detail, textAlign: TextAlign.center),
          const SizedBox(height: 8),
          Text(
            'พื้นที่ ${area.toStringAsFixed(2)} ตารางเมตร',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    ),
  );
}

// หน้าคํานวณ 1
class Calculate1Page extends StatefulWidget {
  const Calculate1Page({super.key});
  @override
  State<Calculate1Page> createState() => _Calculate1PageState();
}

class _Calculate1PageState extends State<Calculate1Page> {
  //====== logic =======
  final heightController = TextEditingController();
  final baseController = TextEditingController();

  double area = 0;
  double base = 0;
  double height = 0;

  void calculate() {
    base = double.tryParse(baseController.text) ?? 0;
    height = double.tryParse(heightController.text) ?? 0;

    setState(() {
      area = base * height * 0.5;
    });
  }

  // ====== หน้าจอ ======
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('พื้นที่สามเหลี่ยม')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          resultCard('ฐานยาว $base เมตร สูง $height เมตร', area),
          const SizedBox(height: 24),
          TextField(
            controller: baseController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'ความยาวฐาน (เมตร)',
              prefixIcon: Icon(Icons.straighten),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: heightController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'ความสูง (เมตร)',
              prefixIcon: Icon(Icons.height),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(onPressed: calculate, child: const Text('คำนวณ')),
        ],
      ),
    );
  }
}

// หน้าคํานวณ 2 (สามเหลี่ยมมุมฉาก)
class Calculate2Page extends StatefulWidget {
  const Calculate2Page({super.key});
  @override
  State<Calculate2Page> createState() => _Calculate2PageState();
}

class _Calculate2PageState extends State<Calculate2Page> {
  //====== logic =======
  final aController = TextEditingController();
  final bController = TextEditingController();

  double area = 0;
  double a = 0;
  double b = 0;

  void calculate() {
    a = double.tryParse(aController.text) ?? 0;
    b = double.tryParse(bController.text) ?? 0;

    setState(() {
      area = a * b * 0.5;
    });
  }

  // ====== หน้าจอ ======
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('สามเหลี่ยมมุมฉาก')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          resultCard('ด้าน a ยาว $a เมตร ด้าน b ยาว $b เมตร', area),
          const SizedBox(height: 24),
          TextField(
            controller: aController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'ด้านประกอบมุมฉาก a (เมตร)',
              prefixIcon: Icon(Icons.straighten),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: bController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'ด้านประกอบมุมฉาก b (เมตร)',
              prefixIcon: Icon(Icons.height),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(onPressed: calculate, child: const Text('คำนวณ')),
        ],
      ),
    );
  }
}