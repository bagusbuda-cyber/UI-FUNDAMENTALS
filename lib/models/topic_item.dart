class TopicItem {
  final String title;
  final String subtitle;
  final bool done;

  const TopicItem({
    required this.title,
    required this.subtitle,
    required this.done,
  });

  factory TopicItem.fromJson(Map<String, dynamic> json) {
    return TopicItem(
      title: (json['title'] ?? '').toString(),
      subtitle: (json['subtitle'] ?? '').toString(),
      done: json['done'] == true,
    );
  }
}