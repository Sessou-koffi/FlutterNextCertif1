import '../exceptions/task_exception.dart';
import '../models/urgent_task.dart';
import '../repositories/task_repository.dart';

class TaskService {
  final TaskRepository repository = TaskRepository();

  Future<void> addTask(
      String title,
      String priority,
      DateTime? dueDate,
      ) async {
    final tasks = await repository.getAll();

    final id = tasks.isEmpty
        ? 1
        : tasks.last.id + 1;

    final task = UrgentTask(
      id: id,
      title: title,
      priority: priority,
      dueDate: dueDate,
    );

    await repository.add(task);
  }

  Future<List<UrgentTask>> getTasks() async {
    return repository.getAll();
  }

  Future<void> markCompleted(int id) async {
    final tasks = await repository.getAll();

    bool found = false;

    for (var t in tasks) {
      if (t.id == id) {
        t.markCompleted();
        found = true;
      }
    }

    if (!found) {
      throw TaskException("Tâche inexistante.");
    }

    await repository.update(tasks);
  }

  Future<void> deleteTask(int id) async {
    await repository.delete(id);
  }

  Future<List<UrgentTask>> sortByPriority() async {
    final tasks = await repository.getAll();

    tasks.sort((a, b) {
      const priorities = {
        "high": 3,
        "medium": 2,
        "low": 1,
      };

      return priorities[b.priority]!
          .compareTo(priorities[a.priority]!);
    });

    return tasks;
  }

  Future<List<UrgentTask>> sortByDate() async {
    final tasks = await repository.getAll();

    tasks.sort((a, b) {
      if (a.dueDate == null && b.dueDate == null) return 0;

      if (a.dueDate == null) return 1;

      if (b.dueDate == null) return -1;

      return a.dueDate!.compareTo(b.dueDate!);
    });

    return tasks;
  }
}