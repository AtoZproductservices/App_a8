import 'package:flutter/material.dart';

class AddNoteScreen extends StatelessWidget {
  final Function(String) onAddNote;

  AddNoteScreen({required this.onAddNote});

  final TextEditingController noteController = TextEditingController();

  void saveNote(BuildContext context) {
    if (noteController.text.isNotEmpty) {
      onAddNote(noteController.text);
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('New Note'),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: noteController,
              decoration: const InputDecoration(
                hintText: 'Write your new note here...',
                border: OutlineInputBorder(),
              ),
              maxLines: 5,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => saveNote(context),
              child: const Text('Save Note'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
              ),
            ),
          ],
        ),
      ),
    );
  }
}