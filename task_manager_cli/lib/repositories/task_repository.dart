import 'dart:convert';
import 'dart:io';

import '../exceptions/task_exception.dart';
import '../models/urgent_task.dart';
import 'repository.dart';

class TaskRepository implements Repository<UrgentTask> {
  final String path = "data/tasks.json";

  Future<File> _getFile() async {
    return File(path);
  }

  @override
  Future<List<UrgentTask>> getAll() async {
    final file = await _getFile();

    if (!await file.exists()) {
      await file.writeAsString("[]");
    }

    final content = await file.readAsString();

    final List data = jsonDecode(content);

    return data.map((e) => UrgentTask.fromJson(e)).toList();
  }

  Future<void> _save(List<UrgentTask> tasks) async {
    final file = await _getFile();

    final jsonData = tasks.map((e) => e.toJson()).toList();

    await file.writeAsString(
      JsonEncoder.withIndent("  ").convert(jsonData),
    );
  }

  @override
  Future<void> add(UrgentTask task) async {
    final tasks = await getAll();

    tasks.add(task);

    await _save(tasks);
  }

  @override
  Future<void> update(List<UrgentTask> tasks) async {
    await _save(tasks);
  }

  @override
  Future<void> delete(int id) async {
    final tasks = await getAll();

    final before = tasks.length;

    tasks.removeWhere((e) => e.id == id);

    if (before == tasks.length) {
      throw TaskException("Tâche introuvable.");
    }

    await _save(tasks);
  }
}