import 'package:flutter/material.dart';

class TaskTile extends StatelessWidget {
  // attributes
  final String taskText;
  final VoidCallback onDelete;  // void function 
  // constructor
  const TaskTile({
    super.key,
    required this.taskText,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(Icons.check_box_outlined),
        title: Text(taskText),
        trailing: IconButton(
          onPressed: onDelete, 
          icon: Icon(Icons.delete, color: Colors.red),
          tooltip: 'Delete',
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(10),
          side: BorderSide(),
        ),
      ),
    );
  }
}