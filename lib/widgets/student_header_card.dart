import 'package:flutter/material.dart';

class StudentHeaderCard extends StatelessWidget {
  final String nim;
  final String name;
  final String course;

  const StudentHeaderCard({
    super.key,
    required this.nim,
    required this.name,
    required this.course,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(12),
      child: ListTile(
        leading: const Icon(Icons.school),
        title: Text('$nim - $name'),
        subtitle: Text(course),
      ),
    );
  }
}