// --- lib/models/note.dart ---

class Note {
  String id;
  String title;
  String content;
  DateTime dateTime;
  int colorValue;

  Note({
    required this.id,
    required this.title,
    required this.content,
    required this.dateTime,
    required this.colorValue,
  });

  // Convert Note to JSON map for storage
  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'content': content,
    'dateTime': dateTime.toIso8601String(),
    'colorValue': colorValue,
  };

  // Create Note from JSON map
  factory Note.fromJson(Map<String, dynamic> json) => Note(
    id: json['id'],
    title: json['title'],
    content: json['content'],
    dateTime: DateTime.parse(json['dateTime']),
    colorValue: json['colorValue'],
  );
}