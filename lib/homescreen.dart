import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taskmanagerapp/task.dart';

 
class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}
 
class _HomeScreenState extends State<HomeScreen> {
  List<Task> _tasks = [];
  TextEditingController _controller = TextEditingController();
 
  @override
  void initState() {
    super.initState();
    _loadTasks();
  }
 
  // ── SharedPreferences: Load tasks ──────────────────────
  void _loadTasks() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> savedTasks = prefs.getStringList('tasks') ?? [];
    setState(() {
      _tasks = savedTasks.map((t) => Task.fromJson(t)).toList();
    });
  }
 
  // ── SharedPreferences: Save tasks ──────────────────────
  void _saveTasks() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> savedTasks = _tasks.map((t) => t.toJson()).toList();
    prefs.setStringList('tasks', savedTasks);
  }
 
  // ── Add Task ───────────────────────────────────────────
  void _addTask(String title) {
    if (title.trim().isEmpty) return;
    setState(() {
      _tasks.add(Task(title: title.trim()));
    });
    _saveTasks();
    _controller.clear();
  }
 
  // ── Delete Task ────────────────────────────────────────
  void _deleteTask(int index) {
    setState(() {
      _tasks.removeAt(index);
    });
    _saveTasks();
  }
 
  // ── Mark Task as Complete / Incomplete ─────────────────
  void _toggleTask(int index) {
    setState(() {
      _tasks[index].isCompleted = !_tasks[index].isCompleted;
    });
    _saveTasks();
  }
 
  // ── Add Task Dialog (action button in AppBar) ──────────
  void _showAddTaskDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Add New Task'),
          content: TextField(
            controller: _controller,
            autofocus: true,
            decoration: InputDecoration(
              hintText: 'Enter task title...',
              border: OutlineInputBorder(),
            ),
            onSubmitted: (value) {
              _addTask(value);
              Navigator.pop(context);
            },
          ),
          actions: [
            TextButton(
              onPressed: () {
                _controller.clear();
                Navigator.pop(context);
              },
              child: Text('Cancel'),
            ),
            ElevatedButton.icon(
              onPressed: () {
                _addTask(_controller.text);
                Navigator.pop(context);
              },
              icon: Icon(Icons.add),
              label: Text('Add'),
            ),
          ],
        );
      },
    );
  }
 
  int get _completedCount => _tasks.where((t) => t.isCompleted).length;
  int get _pendingCount => _tasks.where((t) => !t.isCompleted).length;
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Icon(Icons.task_alt, color: Colors.white),
            SizedBox(width: 8),
            Text(
              'Task Manager',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        backgroundColor: Colors.blue[700],
        actions: [
          IconButton(
            onPressed: _showAddTaskDialog,
            icon: Icon(Icons.add_circle_outline, color: Colors.white),
            tooltip: 'Add Task',
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            margin: EdgeInsets.all(12),
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.blue[700],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _SummaryItem(
                  icon: Icons.list_alt,
                  label: 'Total',
                  count: _tasks.length,
                ),
                _SummaryItem(
                  icon: Icons.check_circle,
                  label: 'Done',
                  count: _completedCount,
                ),
                _SummaryItem(
                  icon: Icons.pending_actions,
                  label: 'Pending',
                  count: _pendingCount,
                ),
              ],
            ),
          ),
          Expanded(
            child: _tasks.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.inbox, size: 60, color: Colors.grey[400]),
                        SizedBox(height: 12),
                        Text(
                          'No tasks yet!',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey[500],
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Tap the + button to add a task',
                          style: TextStyle(color: Colors.grey[400]),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    itemCount: _tasks.length,
                    itemBuilder: (context, index) {
                      Task task = _tasks[index];
                      return Card(
                        margin: EdgeInsets.only(bottom: 8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: ListTile(
                          leading: IconButton(
                            icon: Icon(
                              task.isCompleted
                                  ? Icons.check_circle
                                  : Icons.radio_button_unchecked,
                              color: task.isCompleted
                                  ? Colors.green
                                  : Colors.grey,
                              size: 28,
                            ),
                            onPressed: () => _toggleTask(index),
                          ),
                          title: Text(
                            task.title,
                            style: TextStyle(
                              fontSize: 16,
                              decoration: task.isCompleted
                                  ? TextDecoration.lineThrough
                                  : null,
                              color: task.isCompleted
                                  ? Colors.grey
                                  : Colors.black87,
                            ),
                          ),
                          subtitle: Text(
                            task.isCompleted ? 'Completed' : 'Pending',
                            style: TextStyle(
                              color: task.isCompleted
                                  ? Colors.green
                                  : Colors.orange,
                              fontSize: 12,
                            ),
                          ),
                          trailing: IconButton(
                            icon: Icon(Icons.delete_outline, color: Colors.red),
                            onPressed: () => _deleteTask(index),
                            tooltip: 'Delete Task',
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddTaskDialog,
        backgroundColor: Colors.blue[700],
        child: Icon(Icons.add, color: Colors.white),
        tooltip: 'Add Task',
      ),
    );
  }
}
 
class _SummaryItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final int count;
 
  const _SummaryItem({
    required this.icon,
    required this.label,
    required this.count,
  });
 
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 24),
        SizedBox(height: 4),
        Text(
          '$count',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: TextStyle(color: Colors.white70, fontSize: 12),
        ),
      ],
    );
  }
}