import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class ToDoPage extends StatefulWidget {
  const ToDoPage({super.key});

  @override
  State<ToDoPage> createState() => ToDoPageState();
}

class ToDoPageState extends State<ToDoPage> {
  List<Map<String, dynamic>> todos = [];

  void _showAddOrEditSheet({Map<String, dynamic>? existing, int? index}) {
    final TextEditingController controller =
        TextEditingController(text: existing?['task'] ?? "");
    DateTime? selectedDate = existing?['dueDate'];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF1C242D), 
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(ctx).viewInsets.bottom,
          left: 16,
          right: 16,
          top: 20,
        ),
        child: StatefulBuilder(
          builder: (context, setModalState) => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: controller,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: "Task",
                  labelStyle: TextStyle(color: Colors.white70),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Text(
                    selectedDate == null
                        ? "No due date"
                        : "Due: ${DateFormat('dd MMM yyyy').format(selectedDate!)}",
                    style: const TextStyle(color: Colors.white70),
                  ),
                  const Spacer(),
                  TextButton.icon(
                    onPressed: () async {
                      final now = DateTime.now();
                      final picked = await showDatePicker(
                        context: ctx,
                        initialDate: selectedDate ?? now,
                        firstDate: now.subtract(const Duration(days: 365)),
                        lastDate: now.add(const Duration(days: 365 * 5)),
                      );
                      if (picked != null) {
                        setModalState(() {
                          selectedDate = picked;
                        });
                      }
                    },
                    icon: const Icon(Icons.calendar_today, color: Colors.white70),
                    label: const Text("Pick Date",
                        style: TextStyle(color: Colors.white70)),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (controller.text.isNotEmpty) {
                    if (existing == null) {
                      setState(() {
                        todos.add({
                          'task': controller.text,
                          'done': false,
                          'dueDate': selectedDate,
                        });
                      });
                    } else {
                      setState(() {
                        todos[index!] = {
                          'task': controller.text,
                          'done': existing['done'],
                          'dueDate': selectedDate,
                        };
                      });
                    }
                    Navigator.pop(ctx);
                  }
                },
                child: Text(existing == null ? "Add Task" : "Update Task"),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  void _deleteTask(int index) {
    setState(() {
      todos.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF7C0), 
      appBar: AppBar(
        title: const Text("To-Do List", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF1C242D), 
        centerTitle: false,
        iconTheme: const IconThemeData(color: Colors.white)
      ),
      body: Column(
        children: [
          Expanded(
            child: todos.isEmpty
                ? const Center(
                    child: Text("No tasks yet!",
                        style: TextStyle(color: Colors.black87)),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: todos.length,
                    itemBuilder: (context, index) {
                      final todo = todos[index];
                      return Slidable(
                        key: ValueKey(index),
                        endActionPane: ActionPane(
                          motion: const ScrollMotion(),
                          children: [
                            SlidableAction(
                              onPressed: (_) => _showAddOrEditSheet(
                                  existing: todo, index: index),
                              backgroundColor: Colors.blue,
                              foregroundColor: Colors.white,
                              icon: Icons.edit,
                              label: 'Edit',
                            ),
                            SlidableAction(
                              onPressed: (_) => _deleteTask(index),
                              backgroundColor: Colors.red,
                              foregroundColor: Colors.white,
                              icon: Icons.delete,
                              label: 'Delete',
                            ),
                          ],
                        ),
                        child: Card(
                          color: Colors.yellow.shade200, 
                          child: ListTile(
                            leading: Checkbox(
                              value: todo['done'],
                              onChanged: (val) {
                                setState(() {
                                  todo['done'] = val!;
                                });
                              },
                              checkColor: Colors.black,
                              activeColor: Colors.white,
                            ),
                            title: Text(
                              todo['task'],
                              style: TextStyle(
                                color: Colors.black87,
                                decoration: todo['done']
                                    ? TextDecoration.lineThrough
                                    : null,
                              ),
                            ),
                            subtitle: todo['dueDate'] != null
                                ? Text(
                                    "Due: ${DateFormat('dd MMM yyyy').format(todo['dueDate'])}",
                                    style: const TextStyle(color: Colors.black54),
                                  )
                                : null,
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddOrEditSheet(),
        backgroundColor: Colors.deepOrange,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
