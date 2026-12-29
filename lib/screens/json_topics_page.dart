import 'package:flutter/material.dart';
import '../data/student_data_loader.dart';
import '../models/topic_item.dart';
import '../widgets/student_header_card.dart';
import 'topic_detail_page.dart';

class JsonTopicsPage extends StatefulWidget {
  const JsonTopicsPage({super.key});

  @override
  State<JsonTopicsPage> createState() => _JsonTopicsPageState();
}

class _JsonTopicsPageState extends State<JsonTopicsPage> {
  String nim = StudentDataLoader.fallbackNim;
  String name = StudentDataLoader.fallbackName;
  String course = StudentDataLoader.fallbackCourse;
  List<TopicItem> topics = <TopicItem>[];
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      final data = await StudentDataLoader.load();
      setState(() {
        nim = data.nim;
        name = data.name;
        course = data.course;
        topics = data.topics;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = 'Gagal memuat data: $e';
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter UI Fundamentals - Tahap 14')),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : errorMessage != null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(errorMessage!, textAlign: TextAlign.center),
                  ),
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    StudentHeaderCard(nim: nim, name: name, course: course),
                    Expanded(
                      child: ListView.builder(
                        itemCount: topics.length,
                        itemBuilder: (context, index) {
                          final item = topics[index];
                          return ListTile(
                            leading: Icon(
                              item.done ? Icons.check_circle : Icons.radio_button_unchecked,
                              color: item.done ? Colors.green : Colors.grey,
                            ),
                            title: Text(item.title),
                            subtitle: Text(item.subtitle),
                            trailing: const Icon(Icons.chevron_right),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute<void>(
                                  builder: (_) => TopicDetailPage(
                                    nim: nim,
                                    name: name,
                                    topic: item,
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