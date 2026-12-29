import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/topic_item.dart';

class StudentBundleData {
  final String nim;
  final String name;
  final String course;
  final List<TopicItem> topics;

  const StudentBundleData({
    required this.nim,
    required this.name,
    required this.course,
    required this.topics,
  });
}

class StudentDataLoader {
  static const String fallbackNim = '2415051064';
  static const String fallbackName = 'Made Bagus Buda Ariawan';
  static const String fallbackCourse = 'Pemrograman Mobile';

  static Future<StudentBundleData> load() async {
    final rawJson = await rootBundle.loadString('assets/data/student_data.json');
    final decoded = jsonDecode(rawJson) as Map<String, dynamic>;
    final student = (decoded['student'] as Map<String, dynamic>? ?? {});
    final rawTopics = (decoded['topics'] as List<dynamic>? ?? <dynamic>[]);

    final topics = rawTopics
        .map((e) => TopicItem.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();

    return StudentBundleData(
      nim: (student['nim'] ?? fallbackNim).toString(),
      name: (student['name'] ?? fallbackName).toString(),
      course: (student['course'] ?? fallbackCourse).toString(),
      topics: topics,
    );
  }
}