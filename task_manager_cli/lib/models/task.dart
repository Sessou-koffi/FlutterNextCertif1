import '../interfaces/serializable.dart';

abstract class Task implements Serializable {
  int id;
  String title;
  String priority;
  DateTime? dueDate;
  bool completed;

  Task({
    required this.id,
    required this.title,
    required this.priority,
    this.dueDate,
    this.completed = false,
  });

  void markCompleted() {
    completed = true;
  }

  @override
  Map<String, dynamic> toJson();
}