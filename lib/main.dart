import 'package:flutter/material.dart';
import 'screens/note_main.dart';

void main() {
  runApp(
    MaterialApp(
      title: 'ToDo',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: NoteListScreen(),
    ),
  );
}
