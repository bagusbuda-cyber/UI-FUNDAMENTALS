import 'package:flutter/material.dart';

const String studentName = 'Made Bagus Buda Ariawan';
const String studentId = '2415051064';

class TopicItem {
  final String title;
  final String subtitle;
  bool done;

  TopicItem({
    required this.title,
    required this.subtitle,
    required this.done,
  });
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const TopicListPage(),
    );
  }
}

class TopicListPage extends StatefulWidget {
  const TopicListPage({super.key});

  @override
  State<TopicListPage> createState() => _TopicListPageState();
}

class _TopicListPageState extends State<TopicListPage> {
  final List<TopicItem> topics = [
    TopicItem(title: 'Git & GitHub', subtitle: 'Version control', done: true),
    TopicItem(title: 'Dart Fundamentals', subtitle: 'Language basics', done: true),
    TopicItem(title: 'Flutter UI Fundamentals', subtitle: 'Widgets & layout', done: false),
    TopicItem(title: '$studentId - $studentName', subtitle: 'Pemilik aplikasi', done: false),
  ];

  @override
  Widget build(BuildContext context) {
    final int completedCount = topics.where((t) => t.done).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter UI Fundamentals - Tahap 11'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            margin: const EdgeInsets.all(12),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      '$studentId - $studentName',
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                    ),
                  ),
                  Text('$completedCount/${topics.length} selesai'),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView.separated(
              itemCount: topics.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final item = topics[index];
                return ListTile(
                  leading: Icon(
                    item.done ? Icons.check_circle : Icons.radio_button_unchecked,
                    color: item.done ? Colors.green : Colors.grey,
                  ),
                  title: Text(
                    item.title,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(item.subtitle),
                  trailing: Chip(
                    label: Text(item.done ? 'Selesai' : 'Proses'),
                  ),
                  onTap: () {
                    setState(() {
                      item.done = !item.done;
                    });
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        SnackBar(
                          content: Text(
                            '${item.title}: ${item.done ? "ditandai selesai" : "dipindah ke proses"}',
                          ),
                          duration: const Duration(seconds: 1),
                        ),
                      );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}