import 'package:test/test.dart';
import 'package:task_manager_cli/models/urgent_task.dart';

void main() {
  test("Création d'une tâche", () {
    final task = UrgentTask(
      id: 1,
      title: "Projet Dart",
      priority: "high",
    );

    expect(task.title, "Projet Dart");
  });

  test("Marquer une tâche terminée", () {
    final task = UrgentTask(
      id: 1,
      title: "Projet",
      priority: "medium",
    );

    task.markCompleted();

    expect(task.completed, true);
  });

  test("Conversion JSON", () {
    final task = UrgentTask(
      id: 1,
      title: "JSON",
      priority: "low",
    );

    final json = task.toJson();

    expect(json["title"], "JSON");
  });

  test("Création depuis JSON", () {
    final task = UrgentTask.fromJson({
      "id": 5,
      "title": "Lire",
      "priority": "high",
      "dueDate": null,
      "completed": false
    });

    expect(task.id, 5);
  });

  test("Priorité correcte", () {
    final task = UrgentTask(
      id: 1,
      title: "Urgent",
      priority: "high",
    );

    expect(task.priority, "high");
  });
}