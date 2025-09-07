import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/todo_providers.dart';
import '../widgets/todo_widget.dart';

class TodoHistoryScreen extends StatelessWidget {
  const TodoHistoryScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final completed = Provider.of<TodoProvider>(context).completed;

    return Scaffold(
      appBar: AppBar(title: const Text('Completed Todos')),
      body: completed.isEmpty
          ? const Center(child: Text('Belum ada yang selesai.'))
          : ListView.builder(
              itemCount: completed.length,
              itemBuilder: (ctx, i) {
                final t = completed[i];
                return ListTile(
                  title: Text(t.title, style: const TextStyle(decoration: TextDecoration.lineThrough)),
                  subtitle: t.description != null ? Text(t.description!) : null,
                );
              },
            ),
    );
  }
}
