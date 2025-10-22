import 'package:flutter/material.dart';
import '../models/note.dart';

class NoteProvider extends ChangeNotifier {
  final List<Note> _notes = [];
  int _counter = 0;

  List<Note> get notes => List.unmodifiable(_notes);

  void addNote(String title, String content) {
    _counter++;
    _notes.add(Note(
      id: _counter,
      title: title,
      content: content,
      date: DateTime.now(),
    ));
    notifyListeners();
  }

  void updateNote(int id, String title, String content) {
    final index = _notes.indexWhere((n) => n.id == id);
    if (index != -1) {
      _notes[index] = Note(
        id: id,
        title: title,
        content: content,
        date: DateTime.now(),
      );
      notifyListeners();
    }
  }

  void deleteNote(int id) {
    _notes.removeWhere((n) => n.id == id);
    notifyListeners();
  }
}
