import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/task.dart';
import 'add_task_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Task> tasks = [];
  String searchQuery = "";
  String filter = "All";

  // 🔥 LOAD TASKS
  Future<void> loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    List<String>? taskList = prefs.getStringList('tasks');

    if (taskList != null) {
      setState(() {
        tasks = taskList
            .map((task) => Task.fromJson(jsonDecode(task)))
            .toList();
      });
    }
  }

  // 🔥 SAVE TASKS
  Future<void> saveTasks() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> taskList =
        tasks.map((task) => jsonEncode(task.toJson())).toList();
    await prefs.setStringList('tasks', taskList);
  }

  @override
  void initState() {
    super.initState();
    loadTasks();
  }

  // 🔍 FILTER + SEARCH
  List<Task> get filteredTasks {
    return tasks.where((task) {
      final matchesSearch =
          task.title.toLowerCase().contains(searchQuery.toLowerCase());

      final matchesFilter =
          filter == "All" ? true : task.status == filter;

      return matchesSearch && matchesFilter;
    }).toList();
  }

  // 🔗 BLOCKED LOGIC
  bool isBlocked(Task task) {
    if (task.blockedBy == null) return false;
    return tasks.any((t) => t.id == task.blockedBy && t.status != "Done");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Task Manager"),
        centerTitle: true,
      ),

      body: Column(
        children: [
          // 🔍 SEARCH BAR
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              decoration: const InputDecoration(
                hintText: "Search tasks...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
            ),
          ),

          // 🔽 FILTER
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: DropdownButtonFormField(
              value: filter,
              items: ["All", "To-Do", "Done"]
                  .map((f) => DropdownMenuItem(value: f, child: Text(f)))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  filter = value!;
                });
              },
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
              ),
            ),
          ),

          const SizedBox(height: 10),

          // 📋 TASK LIST
          Expanded(
            child: filteredTasks.isEmpty
                ? const Center(child: Text("No Tasks Found"))
                : ListView.builder(
                    itemCount: filteredTasks.length,
                    itemBuilder: (context, index) {
                      final task = filteredTasks[index];
                      final blocked = isBlocked(task);

                      return Card(
                        margin: const EdgeInsets.all(10),
                        child: ListTile(
                          // 🔥 PREMIUM ICON
                          leading: CircleAvatar(
                            backgroundColor: task.status == "Done"
                                ? Colors.green
                                : blocked
                                    ? Colors.grey
                                    : Colors.blue,
                            child: Icon(
                              task.status == "Done"
                                  ? Icons.check
                                  : blocked
                                      ? Icons.block
                                      : Icons.pending,
                              color: Colors.white,
                            ),
                          ),

                          // 🔥 TITLE
                          title: Text(
                            task.title,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              decoration: task.status == "Done"
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                          ),

                          // 🔥 SUBTITLE
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Status: ${task.status}"),
                              if (blocked)
                                const Text(
                                  "Blocked",
                                  style: TextStyle(color: Colors.red),
                                ),
                            ],
                          ),

                          // 🔥 ACTIONS
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // ✏️ EDIT
                              IconButton(
                                icon: const Icon(Icons.edit),
                                onPressed: () async {
                                  final updatedTask =
                                      await Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => AddTaskScreen(
                                          task: task, tasks: tasks),
                                    ),
                                  );

                                  if (updatedTask != null) {
                                    setState(() {
                                      int i = tasks.indexWhere(
                                          (t) => t.id == updatedTask.id);
                                      tasks[i] = updatedTask;
                                    });
                                    saveTasks();
                                  }
                                },
                              ),

                              // 🗑 DELETE
                              IconButton(
                                icon: const Icon(Icons.delete),
                                onPressed: () {
                                  setState(() {
                                    tasks.removeWhere(
                                        (t) => t.id == task.id);
                                  });
                                  saveTasks();
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),

      // ➕ ADD BUTTON
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final newTask = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AddTaskScreen(tasks: tasks),
            ),
          );

          if (newTask != null && newTask is Task) {
            setState(() {
              tasks.add(newTask);
            });
            saveTasks();
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}