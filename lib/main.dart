import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

const String fallbackName = 'Made Bagus Buda Ariawan';
const String fallbackNim = '2415051064';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const JsonTopicsPage(),
    );
  }
}

class JsonTopicsPage extends StatefulWidget {
  const JsonTopicsPage({super.key});

  @override
  State<JsonTopicsPage> createState() => _JsonTopicsPageState();
}

class _JsonTopicsPageState extends State<JsonTopicsPage> {
  String nim = fallbackNim;
  String name = fallbackName;
  String course = 'Pemrograman Mobile';
  List topics = [];
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    _loadStudentData();
  }

  Future<void> _loadStudentData() async {
    try {
      final rawJson = await rootBundle.loadString('assets/data/student_data.json');
      final decoded = jsonDecode(rawJson) as Map<String, dynamic>;
      final student = (decoded['student'] as Map<String, dynamic>? ?? {});
      final rawTopics = (decoded['topics'] as List<dynamic>? ?? <dynamic>[]);

      setState(() {
        nim = (student['nim'] ?? fallbackNim).toString();
        name = (student['name'] ?? fallbackName).toString();
        course = (student['course'] ?? 'Pemrograman Mobile').toString();
        topics = rawTopics.map((e) => Map<String, dynamic>.from(e as Map)).toList();
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = 'Gagal memuat JSON: $e';
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter UI Fundamentals - Tahap 13'),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : errorMessage != null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(errorMessage!, textAlign:TextAlign.center),
                  ),
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Card(
                      margin: const EdgeInsets.all(12),
                      child: ListTile(
                        leading: const Icon(Icons.school),
                        title: Text('$nim - $name'),
                        subtitle: Text(course),
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        itemCount: topics.length,
                        itemBuilder: (context, index) {
                          final item = topics[index];
                          final bool isDone = item['done'] == true;
                          final String title = (item['title'] ?? '').toString();
                          final String subtitle = (item['subtitle'] ?? '').toString();

                          return ListTile(
                            leading: Icon(
                              isDone ? Icons.check_circle : Icons.radio_button_unchecked,
                              color: isDone ? Colors.green : Colors.grey,
                            ),
                            title: Text(title),
                            subtitle: Text(subtitle),
                            trailing: const Icon(Icons.chevron_right),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute<void>(
                                  builder: (_) => TopicDetailPage(
                                    nim: nim,
                                    name: name,
                                    title: title,
                                    subtitle: subtitle,
                                    done: isDone,
                                  ),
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

class TopicDetailPage extends StatelessWidget {
  final String nim;
  final String name;
  final String title;
  final String subtitle;
  final bool done;

  const TopicDetailPage({
    super.key,
    required this.nim,
    required this.name,
    required this.title,
    required this.subtitle,
    required this.done,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  '$nim - $name',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                Text(
                  title,
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(subtitle),
                const SizedBox(height: 12),
                Text('Status: ${done ? "Selesai" : "Belum selesai"}'),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Kembali'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}