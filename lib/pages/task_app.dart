import 'package:flutter/material.dart';

class TaskApp extends StatelessWidget {
  const TaskApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Notas de Tarefas',
      home: TaskScreen(),
    );
  }
}

class TaskScreen extends StatefulWidget {
  const TaskScreen({super.key});

  @override
  _TaskScreenState createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {
  // Lista simulada de tarefas
  List<Task> tasks = List.generate(
    5,
    (index) => Task(
      title: 'Task 2022-07-09 18:08:3${index + 1}.00000${index + 1}',
      completed: false,
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kindacode.com'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ElevatedButton(
              onPressed: () {
                // Aqui você pode implementar a lógica de exibir tarefas concluídas
              },
              child: const Text("View Completed Tasks"),
            ),
            const SizedBox(height: 16),
            Text(
              'You have ${tasks.where((t) => !t.completed).length} uncompleted tasks',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: tasks.length,
                itemBuilder: (context, index) {
                  return Card(
                    color: Colors.yellow[700],
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    child: ListTile(
                      title: Text(
                        tasks[index].title,
                        style: const TextStyle(fontSize: 14),
                      ),
                      trailing: Checkbox(
                        value: tasks[index].completed,
                        onChanged: (bool? value) {
                          setState(() {
                            tasks[index].completed = value ?? false;
                          });
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (_) => AlertDialog(
              title: const Text('Informação'),
              content: const Text('Você está no App de Notas de Tarefas'),
              actions: [
                TextButton(
                  child: const Text('Fechar'),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

class Task {
  String title;
  bool completed;

  Task({required this.title, this.completed = false});
}