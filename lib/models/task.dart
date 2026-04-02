import 'dart:convert';

class Task {
  String id;
  String title;
  String description;
  DateTime dueDate;
  String status;
  String? blockedBy;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.dueDate,
    required this.status,
    this.blockedBy,
  });

  // 🔥 Convert to JSON
  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'dueDate': dueDate.toIso8601String(),
        'status': status,
        'blockedBy': blockedBy,
      };

  // 🔥 Convert from JSON
  factory Task.fromJson(Map<String, dynamic> json) => Task(
        id: json['id'],
        title: json['title'],
        description: json['description'],
        dueDate: DateTime.parse(json['dueDate']),
        status: json['status'],
        blockedBy: json['blockedBy'],
      );
}