import 'task.dart';

class UrgentTask extends Task {
  UrgentTask({
    required super.id,
    required super.title,
    required super.priority,
    super.dueDate,
    super.completed,
  });

  factory UrgentTask.fromJson(Map<String, dynamic> json) {
    return UrgentTask(
      id: json['id'],
      title: json['title'],
      priority: json['priority'],
      dueDate: json['dueDate'] != null
          ? DateTime.parse(json['dueDate'])
          : null,
      completed: json['completed'],
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "title": title,
      "priority": priority,
      "dueDate": dueDate?.toIso8601String(),
      "completed": completed,
    };
  }

  @override
  String toString() {
    return '''
ID : $id
Titre : $title
Priorité : $priority
Date limite : ${dueDate ?? "Aucune"}
Terminée : ${completed ? "Oui" : "Non"}
''';
  }
}