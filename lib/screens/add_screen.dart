import 'package:flutter/material.dart';

import '../models/task.dart';

/// S2: Enter a title and pop a new Task back to Home.
class AddScreen extends StatelessWidget {
  const AddScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add · 67130433')),
      body: TextField(
        autofocus: true,
        decoration: const InputDecoration(
          hintText: 'Enter task title',
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
        textInputAction: TextInputAction.done,
        onSubmitted: (text) {
          final title = text.trim();
          if (title.isEmpty) return;
          Navigator.pop(context, Task(title));
        },
      ),
    );
  }
}
