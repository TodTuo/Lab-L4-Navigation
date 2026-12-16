import 'package:flutter/material.dart';

import '../models/task.dart';
import 'add_screen.dart';
import 'detail_screen.dart';

/// S1: The start screen and the hub of the navigation map.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Task> _tasks = [Task('Read T4 notes')];

  Future<void> _openAdd() async {
    final task = await Navigator.push<Task>(
      context,
      MaterialPageRoute<Task>(builder: (_) => const AddScreen()),
    );

    if (!mounted || task == null) return;
    setState(() => _tasks.add(task));
  }

  Future<void> _openDetail(Task task) async {
    final done = await Navigator.push<bool>(
      context,
      MaterialPageRoute<bool>(
        builder: (_) => DetailScreen(task: task),
      ),
    );

    if (!mounted || done != true) return;
    setState(() => task.done = true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lab L4 · 67130433')),
      body: _tasks.isEmpty
          ? const Center(child: Text('No tasks yet. Tap + to add one.'))
          : ListView(
              children: [
                for (final task in _tasks)
                  ListTile(
                    title: Text(task.title),
                    subtitle: Text(task.status),
                    onTap: () => _openDetail(task),
                  ),
              ],
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAdd,
        child: const Icon(Icons.add),
      ),
    );
  }
}
