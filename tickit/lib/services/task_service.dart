import 'package:shared_preferences/shared_preferences.dart';
import '../../models/task.dart';

class TaskService {
  static const String _storageKey = 'todo_tasks';

  // Load all tasks from local storage
  Future<List<Task>> loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final String? tasksJson = prefs.getString(_storageKey);

    if (tasksJson == null || tasksJson.isEmpty) {
      return [];
    }

    return Task.decodeList(tasksJson);
  }

  // Save all tasks to local storage
  Future<void> saveTasks(List<Task> tasks) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_storageKey, Task.encodeList(tasks));
  }

  // Add a new task
  Future<List<Task>> addTask(List<Task> tasks, String title) async {
    final newTask = Task(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
    );
    tasks.add(newTask);
    await saveTasks(tasks);
    return tasks;
  }

  // Toggle task completion status
  Future<List<Task>> toggleTask(List<Task> tasks, String taskId) async {
    final index = tasks.indexWhere((t) => t.id == taskId);
    if (index != -1) {
      tasks[index].isCompleted = !tasks[index].isCompleted;
      tasks[index].completedAt =
          tasks[index].isCompleted ? DateTime.now() : null;
      await saveTasks(tasks);
    }
    return tasks;
  }

  // Delete a task
  Future<List<Task>> deleteTask(List<Task> tasks, String taskId) async {
    tasks.removeWhere((t) => t.id == taskId);
    await saveTasks(tasks);
    return tasks;
  }

  // Get only active (not completed) tasks
  List<Task> getActiveTasks(List<Task> tasks) {
    return tasks.where((t) => !t.isCompleted).toList();
  }

  // Get only completed tasks
  List<Task> getCompletedTasks(List<Task> tasks) {
    return tasks.where((t) => t.isCompleted).toList();
  }
}
