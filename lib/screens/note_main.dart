import 'package:flutter/material.dart';
import 'note_add.dart';

class NoteListScreen extends StatefulWidget {
  const NoteListScreen({super.key});

  @override
  State<NoteListScreen> createState() => _NoteListScreenState();
}

class _NoteListScreenState extends State<NoteListScreen> {
  final List<String> notes = [];

  void addNote(String newNote) {
    setState(() {
      notes.add(newNote);
    });
  }

  void deleteNote(int index) {
    setState(() {
      notes.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ToDo'),
        elevation: 0,
      ),
      body: notes.isEmpty
          ? const Center(
        child: Text(
          'No notes yet. Add one!',
          style: TextStyle(fontSize: 18, color: Colors.grey),
        ),
      )
          : ListView.builder(
        itemCount: notes.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: ListTile(
              title: Text(notes[index]),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () => deleteNote(index),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Naya note add karne ki screen par jaana
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => AddNoteScreen(onAddNote: addNote),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}