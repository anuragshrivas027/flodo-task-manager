import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/api_service.dart';

class AddEditTaskScreen extends StatefulWidget {
  final Map? task;

  const AddEditTaskScreen({super.key, this.task});

  @override
  _AddEditTaskScreenState createState() => _AddEditTaskScreenState();
}

class _AddEditTaskScreenState extends State<AddEditTaskScreen> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  String status = "To-Do";
  DateTime? selectedDate;
  bool isLoading = false;

  List tasks = []; // 🔥 all tasks
  int? blockedBy; // 🔥 selected blocked task id

  @override
  void initState() {
    super.initState();
    loadTasks();

    if (widget.task != null) {
      // EDIT MODE
      titleController.text = widget.task!['title'];
      descriptionController.text = widget.task!['description'];
      status = widget.task!['status'];
      selectedDate = DateTime.parse(widget.task!['due_date']);
      blockedBy = widget.task!['blocked_by'];
    } else {
      // ADD MODE
      loadDraft();
    }
  }

  // 🔹 Fetch all tasks for dropdown
  Future<void> loadTasks() async {
    try {
      final data = await ApiService.getTasks();
      setState(() {
        tasks = data;
      });
    } catch (e) {
      print("Error loading tasks");
    }
  }

  // 🔹 Load draft
  Future<void> loadDraft() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      titleController.text = prefs.getString('draft_title') ?? '';
      descriptionController.text = prefs.getString('draft_description') ?? '';
      status = prefs.getString('draft_status') ?? 'To-Do';

      String? date = prefs.getString('draft_date');
      if (date != null) {
        selectedDate = DateTime.parse(date);
      }

      blockedBy = prefs.getInt('draft_blocked_by');
    });
  }

  // 🔹 Save draft
  Future<void> saveDraft() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString('draft_title', titleController.text);
    await prefs.setString('draft_description', descriptionController.text);
    await prefs.setString('draft_status', status);

    if (selectedDate != null) {
      await prefs.setString('draft_date', selectedDate.toString());
    }

    if (blockedBy != null) {
      await prefs.setInt('draft_blocked_by', blockedBy!);
    }
  }

  // 🔹 Pick date
  Future<void> pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
      saveDraft();
    }
  }

  // 🔹 Save / Update task
  Future<void> saveTask() async {
    if (titleController.text.isEmpty ||
        descriptionController.text.isEmpty ||
        selectedDate == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Please fill all fields")));
      return;
    }

    setState(() {
      isLoading = true;
    });

    // ⏳ REQUIRED DELAY
    await Future.delayed(Duration(seconds: 2));

    try {
      if (widget.task == null) {
        await ApiService.createTask({
          "title": titleController.text,
          "description": descriptionController.text,
          "due_date": selectedDate.toString().split(" ")[0],
          "status": status,
          "blocked_by": blockedBy,
        });
      } else {
        await ApiService.updateTask(widget.task!['id'], {
          "title": titleController.text,
          "description": descriptionController.text,
          "due_date": selectedDate.toString().split(" ")[0],
          "status": status,
          "blocked_by": blockedBy,
        });
      }

      // Clear draft
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();

      Navigator.pop(context, true);
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error saving task")));
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.task == null ? "Add Task" : "Edit Task"),
        backgroundColor: Color(0xFF4CAF50),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // Title
            TextField(
              controller: titleController,
              onChanged: (_) => saveDraft(),
              decoration: InputDecoration(
                labelText: "Title",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 12),

            // Description
            TextField(
              controller: descriptionController,
              onChanged: (_) => saveDraft(),
              decoration: InputDecoration(
                labelText: "Description",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 12),

            // Status
            DropdownButtonFormField(
              initialValue: status,
              items: [
                "To-Do",
                "In Progress",
                "Done",
              ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
              onChanged: (value) {
                setState(() {
                  status = value.toString();
                });
                saveDraft();
              },
              decoration: InputDecoration(
                labelText: "Status",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 12),

            // 🔥 BLOCKED BY DROPDOWN
            DropdownButtonFormField<int?>(
              initialValue: blockedBy,
              hint: Text("Blocked By (Optional)"),
              items: [
                DropdownMenuItem(value: null, child: Text("None")),
                ...tasks
                    .where(
                      (t) =>
                          widget.task == null || t['id'] != widget.task!['id'],
                    )
                    .map(
                      (task) => DropdownMenuItem<int>(
                        value: task['id'],
                        child: Text(task['title']),
                      ),
                    ),
              ],
              onChanged: (value) {
                setState(() {
                  blockedBy = value;
                });
                saveDraft();
              },
              decoration: InputDecoration(border: OutlineInputBorder()),
            ),
            SizedBox(height: 12),

            // Date picker
            Row(
              children: [
                Expanded(
                  child: Text(
                    selectedDate == null
                        ? "No date selected"
                        : selectedDate.toString().split(" ")[0],
                  ),
                ),
                ElevatedButton(onPressed: pickDate, child: Text("Pick Date")),
              ],
            ),
            SizedBox(height: 20),

            // Save button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isLoading ? null : saveTask,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF4CAF50),
                ),
                child: isLoading
                    ? CircularProgressIndicator(color: Colors.white)
                    : Text(widget.task == null ? "Save Task" : "Update Task"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
