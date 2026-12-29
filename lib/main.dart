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
          title: const Text('Flutter UI Fundamentals - Tahap 6'),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.person, size: 64),
              const SizedBox(height: 12),
              Text(
                studentName,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              Text(studentId),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: const [
                  Column(
                    children: [
                      Text('8', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      Text('Widget'),
                    ],
                  ),
                  Column(
                    children: [
                      Text('4', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      Text('Layout'),
                    ],
                  ),
                  Column(
                    children: [
                      Text('1', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      Text('State'),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}