import 'dart:io';

import 'package:task_manager_cli/services/task_service.dart';
import 'package:task_manager_cli/utils/menu.dart';
import 'package:task_manager_cli/exceptions/task_exception.dart';

void main() async {
  final service = TaskService();

  while (true) {
    showMenu();

    stdout.write("\nVotre choix : ");
    final choice = stdin.readLineSync();

    switch (choice) {
      case "1":
        stdout.write("Titre : ");
        final title = stdin.readLineSync() ?? "";

        stdout.write("Priorité (low/medium/high) : ");
        final priority = stdin.readLineSync() ?? "low";

        stdout.write("Date limite (yyyy-mm-dd) ou vide : ");
        final inputDate = stdin.readLineSync();

        DateTime? dueDate;

        if (inputDate != null && inputDate.isNotEmpty) {
          try {
            dueDate = DateTime.parse(inputDate);
          } catch (_) {
            print("Date invalide.");
          }
        }

        try {
          await service.addTask(title, priority, dueDate);
          print("\nTâche ajoutée !");
        } catch (e) {
          print(e);
        }

        break;

      case "2":
        final tasks = await service.getTasks();

        if (tasks.isEmpty) {
          print("\nAucune tâche.");
        } else {
          for (var task in tasks) {
            print("----------------------");
            print(task);
          }
        }

        break;

      case "3":
        final tasks = await service.sortByPriority();

        for (var task in tasks) {
          print("----------------------");
          print(task);
        }

        break;

      case "4":
        final tasks = await service.sortByDate();

        for (var task in tasks) {
          print("----------------------");
          print(task);
        }

        break;

      case "5":
        stdout.write("ID : ");
        final id = int.tryParse(stdin.readLineSync() ?? "");

        if (id == null) {
          print("ID invalide.");
          break;
        }

        try {
          await service.markCompleted(id);
          print("Tâche terminée.");
        } on TaskException catch (e) {
          print(e);
        }

        break;

      case "6":
        stdout.write("ID : ");
        final id = int.tryParse(stdin.readLineSync() ?? "");

        if (id == null) {
          print("ID invalide.");
          break;
        }

        try {
          await service.deleteTask(id);
          print("Tâche supprimée.");
        } on TaskException catch (e) {
          print(e);
        }

        break;

      case "0":
        print("Au revoir !");
        exit(0);

      default:
        print("Choix invalide.");
    }
  }
}