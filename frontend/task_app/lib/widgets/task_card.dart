import 'package:flutter/material.dart';

class TaskCard extends StatelessWidget {
  final Map task;
  final List allTasks;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  const TaskCard({
    super.key,
    required this.task,
    required this.allTasks,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    // 🔒 Correct Blocked Logic
    bool isBlocked = false;

    if (task['blocked_by'] != null) {
      final blockingTask = allTasks.firstWhere(
        (t) => t['id'] == task['blocked_by'],
        orElse: () => null,
      );

      if (blockingTask != null && blockingTask['status'] != "Done") {
        isBlocked = true;
      }
    }

    // 🎨 Status Color
    Color statusColor;
    switch (task['status']) {
      case "Done":
        statusColor = Colors.green;
        break;
      case "In Progress":
        statusColor = Colors.orange;
        break;
      default:
        statusColor = Colors.red;
    }

    return Opacity(
      opacity: isBlocked ? 0.5 : 1,
      child: Card(
        margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: ListTile(
          // Title
          title: Text(
            task['title'],
            style: TextStyle(
              decoration: task['status'] == "Done"
                  ? TextDecoration.lineThrough
                  : null,
            ),
          ),

          // Subtitle
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(task['description']),
              SizedBox(height: 4),
              Text("Due: ${task['due_date']}"),
            ],
          ),

          // Actions
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // ✏️ EDIT
              IconButton(
                icon: Icon(Icons.edit, color: Colors.blue),
                onPressed: isBlocked ? null : onEdit,
              ),

              // 🗑️ DELETE
              IconButton(
                icon: Icon(Icons.delete, color: Colors.red),
                onPressed: onDelete,
              ),

              SizedBox(width: 4),

              // Status Badge
              Container(
                padding: EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  task['status'],
                  style: TextStyle(color: statusColor, fontSize: 12),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
