import 'package:flutter/material.dart';

const String studentName = 'Made Bagus Buda Ariawan';
const String studentId = '2415051064';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Flutter UI Fundamentals - Tahap 5'),
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircleAvatar(
                  radius: 46,
                  backgroundImage: AssetImage('assets/images/profile.jpg'),
                  child: Icon(Icons.person, size: 40),
                ),
                const SizedBox(height: 12),
                Text(
                  studentName,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  studentId,
                  style: const TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Tertarik membangun aplikasi mobile Flutter yang responsif dan terintegrasi backend.',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.phone_android),
                    SizedBox(width: 8),
                    Text('Mobile Programming Student'),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}