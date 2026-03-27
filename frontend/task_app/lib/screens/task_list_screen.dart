import 'package:flutter/material.dart';
import '../widgets/task_card.dart';
import '../services/api_service.dart';
import 'add_edit_task_screen.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  _TaskListScreenState createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  List tasks = [];
  List allTasks = [];
  bool isLoading = false;

  String searchQuery = "";
  String selectedFilter = "All";

  @override
  void initState() {
    super.initState();
    fetchTasks();
  }

  Future<void> fetchTasks() async {
    setState(() {
      isLoading = true;
    });

    try {
      final data = await ApiService.getTasks();

      allTasks = data;
      applyFilters();
    } catch (e) {
      print("ERROR: $e");
    }

    setState(() {
      isLoading = false;
    });
  }

  // 🔍 + 🎯 Combined filter
  void applyFilters() {
    List filtered = allTasks;

    // Search filter
    if (searchQuery.isNotEmpty) {
      filtered = filtered.where((task) {
        final title = task['title'].toString().toLowerCase();
        return title.contains(searchQuery.toLowerCase());
      }).toList();
    }

    // Status filter
    if (selectedFilter != "All") {
      filtered = filtered.where((task) {
        return task['status'] == selectedFilter;
      }).toList();
    }

    setState(() {
      tasks = filtered;
    });
  }

  void filterTasks(String query) {
    searchQuery = query;
    applyFilters();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Task Manager"),
        backgroundColor: Color(0xFF4CAF50),
        elevation: 0,
      ),
      body: Column(
        children: [
          // 🔍 Search Bar
          Padding(
            padding: EdgeInsets.all(12),
            child: TextField(
              onChanged: filterTasks,
              decoration: InputDecoration(
                hintText: "Search tasks...",
                hintStyle: TextStyle(color: Colors.grey[500]),
                prefixIcon: Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                contentPadding: EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // 🎯 Filter Chips
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Wrap(
              spacing: 8,
              children: ["All", "To-Do", "In Progress", "Done"].map((filter) {
                final isSelected = selectedFilter == filter;

                return ChoiceChip(
                  label: Text(filter),
                  selected: isSelected,
                  onSelected: (_) {
                    setState(() {
                      selectedFilter = filter;
                    });
                    applyFilters();
                  },
                );
              }).toList(),
            ),
          ),
          SizedBox(height: 10),

          // 📋 Task List / Loader
          Expanded(
            child: isLoading
                ? Center(child: CircularProgressIndicator())
                : tasks.isEmpty
                ? Center(
                    child: Text(
                      "No tasks found",
                      style: TextStyle(color: Colors.grey, fontSize: 16),
                    ),
                  )
                : ListView.builder(
                    itemCount: tasks.length,
                    itemBuilder: (context, index) {
                      return TaskCard(
                        task: tasks[index],
                        allTasks: allTasks, // 🔥 BLOCKED LOGIC SUPPORT
                        // 🗑️ DELETE
                        onDelete: () async {
                          await ApiService.deleteTask(tasks[index]['id']);
                          fetchTasks();
                        },

                        // ✏️ EDIT
                        onEdit: () async {
                          final result = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  AddEditTaskScreen(task: tasks[index]),
                            ),
                          );

                          if (result == true) {
                            fetchTasks();
                          }
                        },
                      );
                    },
                  ),
          ),
        ],
      ),

      // ➕ Add Task
      floatingActionButton: FloatingActionButton(
        backgroundColor: Color(0xFF4CAF50),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddEditTaskScreen()),
          );

          if (result == true) {
            fetchTasks();
          }
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
