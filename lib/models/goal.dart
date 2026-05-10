// lib/models/goal.dart

class Goal {
  final String id;
  String title;
  String category;
  int durationDays;
  DateTime startDate;
  String note;
  String reminderTime;
  int completedDays;

  Goal({
    required this.id,
    required this.title,
    required this.category,
    required this.durationDays,
    required this.startDate,
    this.note = '',
    this.reminderTime = '08:00',
    this.completedDays = 0,
  });

  int get daysLeft => durationDays - completedDays;
  double get progress => completedDays / durationDays;

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'category': category,
        'durationDays': durationDays,
        'startDate': startDate.toIso8601String(),
        'note': note,
        'reminderTime': reminderTime,
        'completedDays': completedDays,
      };

  factory Goal.fromJson(Map<String, dynamic> json) => Goal(
        id: json['id'],
        title: json['title'],
        category: json['category'],
        durationDays: json['durationDays'],
        startDate: DateTime.parse(json['startDate']),
        note: json['note'] ?? '',
        reminderTime: json['reminderTime'] ?? '08:00',
        completedDays: json['completedDays'] ?? 0,
      );
}