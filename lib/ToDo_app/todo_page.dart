import 'package:flutter/material.dart';
import 'package:flutter_colle/ToDo_app/stockage_service.dart';
import 'package:flutter_colle/ToDo_app/task_tile.dart';

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {

  // stockage service
  final StockageService _stockage = StockageService();

  // controller
  final TextEditingController _taskController = TextEditingController();

  // tasks list
  List<String> _tasks = [];

  // lifecycle method called once when the widget is created
  @override
  void initState() {
    load();
    super.initState();
  }

  // Get saved data from local storage  
  Future<void> load() async {
    final data = await _stockage.loadTasks();
    setState(() {
      _tasks = data;
    });
  }

  // add task
  void addTask(){
    final taskText = _taskController.text.trim();
    if(taskText.isEmpty) return;
    setState(() {
      _tasks.add(taskText);
    });
    _taskController.clear();
    _stockage.saveTasks(_tasks);  // save the list
  }

  // remove task
  void deleteTask(int index){
    setState(() {
      _tasks.removeAt(index);
    });
    _stockage.saveTasks(_tasks);  // save the list
  }

  // lifecycle method
  @override
  void dispose() {
    _taskController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // App Bar
      appBar: AppBar(
        title: Text("To Do List"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            
            Row(
              children: [
                // new task input    
                Expanded(
                  child: TextField(
                    controller: _taskController,
                    decoration: InputDecoration(
                      hintText: 'New Task ...',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => addTask(),
                  ),
                ),

                SizedBox(width: 8),
                // add task button
                ElevatedButton(
                  onPressed: addTask, 
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    minimumSize: Size(0, 56),  // set height to 56 px because TextField height is 56 by default
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(8),
                    ),
                    elevation: 2,
                  ),
                  child: Text(
                    "Add Task",
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ],
            ),

            SizedBox(height: 40),

            // display taks list
            Expanded(
              child: _tasks.isEmpty 
                  ? Center(child: Text("No tasks for the moment"))
                  : ListView.builder(
                    itemCount: _tasks.length,
                    itemBuilder: (context, index) => TaskTile(
                      taskText: _tasks[index],
                      onDelete: () => deleteTask(index),
                    ),
                  ),
            ),
        
          ],
        ),
      ),

    );
  }
}