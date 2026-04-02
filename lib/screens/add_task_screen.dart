import 'package:flutter/material.dart';
import '../models/task.dart';

class AddTaskScreen extends StatefulWidget {
  final Task? task; // for edit
  final List<Task> tasks; // for blocked dropdown

  const AddTaskScreen({super.key, this.task, required this.tasks});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descController = TextEditingController();

  String status = "To-Do";
  String? selectedBlockedTaskId;

  bool isLoading = false;

  @override
  void initState() {
    super.initState();

    // 🔥 EDIT MODE
    if (widget.task != null) {
      titleController.text = widget.task!.title;
      descController.text = widget.task!.description;
      status = widget.task!.status;
      selectedBlockedTaskId = widget.task!.blockedBy;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.task == null ? "Add Task" : "Edit Task"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // 📝 TITLE
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: "Title"),
            ),

            const SizedBox(height: 10),

            // 📝 DESCRIPTION
            TextField(
              controller: descController,
              decoration: const InputDecoration(labelText: "Description"),
            ),

            const SizedBox(height: 10),

            // 🔽 STATUS
            DropdownButtonFormField<String>(
              value: status,
              items: ["To-Do", "Done"]
                  .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  status = value!;
                });
              },
              decoration: const InputDecoration(labelText: "Status"),
            ),

            const SizedBox(height: 10),

            // 🔗 BLOCKED BY
            DropdownButtonFormField<String>(
              hint: const Text("Blocked By (optional)"),
              value: selectedBlockedTaskId,
              isExpanded: true,
              items: widget.tasks
                  .where((t) => widget.task == null || t.id != widget.task!.id)
                  .map((t) => DropdownMenuItem(
                        value: t.id,
                        child: Text(t.title),
                      ))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedBlockedTaskId = value;
                });
              },
            ),

            const SizedBox(height: 20),

            // 💾 SAVE BUTTON
            ElevatedButton(
              onPressed: isLoading
                  ? null
                  : () async {
                      if (titleController.text.isEmpty) return;

                      setState(() {
                        isLoading = true;
                      });

                      await Future.delayed(
                          const Duration(milliseconds: 300));

                      final task = Task(
                        id: widget.task?.id ??
                            DateTime.now().toString(),
                        title: titleController.text,
                        description: descController.text,
                        dueDate: DateTime.now(),
                        status: status,
                        blockedBy: selectedBlockedTaskId,
                      );

                      Navigator.pop(context, task);
                    },
              child: isLoading
                  ? const CircularProgressIndicator()
                  : const Text("Save"),
            ),
          ],
        ),
      ),
    );
  }
}