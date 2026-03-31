import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../models/task.dart';
import '../../services/task_service.dart';
import '../../widgets/task_tile.dart';

class CompletedScreen extends StatefulWidget {
  final List<Task> allTasks;
  final TaskService taskService;
  final Function(List<Task>) onTasksUpdated;

  const CompletedScreen({
    super.key,
    required this.allTasks,
    required this.taskService,
    required this.onTasksUpdated,
  });

  @override
  State<CompletedScreen> createState() => _CompletedScreenState();
}

class _CompletedScreenState extends State<CompletedScreen> {
  late List<Task> _allTasks;

  @override
  void initState() {
    super.initState();
    _allTasks = widget.allTasks;
  }

  Future<void> _toggleTask(String taskId) async {
    final updatedTasks =
        await widget.taskService.toggleTask(_allTasks, taskId);
    setState(() {
      _allTasks = updatedTasks;
    });
    widget.onTasksUpdated(updatedTasks);
  }

  Future<void> _deleteTask(String taskId) async {
    final updatedTasks =
        await widget.taskService.deleteTask(_allTasks, taskId);
    setState(() {
      _allTasks = updatedTasks;
    });
    widget.onTasksUpdated(updatedTasks);
  }

  Future<void> _clearAllCompleted() async {
    final completedIds = widget.taskService
        .getCompletedTasks(_allTasks)
        .map((t) => t.id)
        .toList();

    for (final id in completedIds) {
      _allTasks.removeWhere((t) => t.id == id);
    }
    await widget.taskService.saveTasks(_allTasks);

    setState(() {});
    widget.onTasksUpdated(_allTasks);
  }

  @override
  Widget build(BuildContext context) {
    final completedTasks = widget.taskService.getCompletedTasks(_allTasks);

    return Scaffold(
      backgroundColor: const Color(0xFF0A0E21),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0E21),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded,
              color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Completed',
          style: TextStyle(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          if (completedTasks.isNotEmpty)
            TextButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    backgroundColor: const Color(0xFF16213E),
                    title: const Text(
                      'Clear All?',
                      style: TextStyle(color: Colors.white),
                    ),
                    content: const Text(
                      'This will permanently delete all completed tasks.',
                      style: TextStyle(color: Color(0xFF8B9DC3)),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(ctx),
                        child: const Text(
                          'Cancel',
                          style: TextStyle(color: Color(0xFF53637A)),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(ctx);
                          _clearAllCompleted();
                        },
                        child: const Text(
                          'Clear',
                          style: TextStyle(color: Color(0xFFE63946)),
                        ),
                      ),
                    ],
                  ),
                );
              },
              child: const Text(
                'Clear All',
                style: TextStyle(
                  color: Color(0xFFE63946),
                  fontSize: 14,
                ),
              ),
            ),
        ],
      ),
      body: completedTasks.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.inbox_rounded,
                    size: 80,
                    color: Colors.white.withAlpha(25),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No completed tasks',
                    style: TextStyle(
                      color: Colors.white.withAlpha(100),
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Finished tasks will appear here',
                    style: TextStyle(
                      color: Colors.white.withAlpha(60),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Summary card
                Container(
                  margin: const EdgeInsets.all(16),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF0F3460), Color(0xFF16213E)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: const Color(0xFF00B4D8).withAlpha(40),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.emoji_events_rounded,
                          color: Color(0xFF00B4D8),
                          size: 26,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${completedTasks.length} task${completedTasks.length == 1 ? '' : 's'} completed',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Great progress! Keep it up.',
                            style: TextStyle(
                              color: Color(0xFF8B9DC3),
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Completed tasks list
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.only(bottom: 24),
                    itemCount: completedTasks.length,
                    itemBuilder: (context, index) {
                      final task = completedTasks[index];
                      return Column(
                        children: [
                          TaskTile(
                            task: task,
                            onToggle: () => _toggleTask(task.id),
                            onDelete: () => _deleteTask(task.id),
                          ),
                          if (task.completedAt != null)
                            Padding(
                              padding: const EdgeInsets.only(
                                  left: 76, bottom: 4),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  'Completed ${DateFormat('MMM d, h:mm a').format(task.completedAt!)}',
                                  style: const TextStyle(
                                    color: Color(0xFF53637A),
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}
