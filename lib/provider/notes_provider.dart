import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../model/note.dart';

class NotesProvider extends ChangeNotifier {
  static const String _storageKey = 'notes';

  final List<Note> _notes = [];
  String _query = '';
  bool _loaded = false;

  bool get loaded => _loaded;

  List<Note> get notes {
    final query = _query.trim().toLowerCase();
    final filtered = query.isEmpty
        ? List<Note>.from(_notes)
        : _notes
            .where(
              (note) =>
                  note.title.toLowerCase().contains(query) ||
                  note.content.toLowerCase().contains(query),
            )
            .toList();
    filtered.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return filtered;
  }

  bool get isSearching => _query.trim().isNotEmpty;

  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getStringList(_storageKey) ?? [];
      _notes
        ..clear()
        ..addAll(
          saved.map(
            (item) => Note.fromJson(jsonDecode(item) as Map<String, dynamic>),
          ),
        );
    } catch (_) {
      _notes.clear();
    }
    _loaded = true;
    notifyListeners();
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _storageKey,
      _notes.map((note) => jsonEncode(note.toJson())).toList(),
    );
  }

  Future<void> addNote(String title, String content) async {
    final now = DateTime.now();
    _notes.add(
      Note(
        id: now.microsecondsSinceEpoch.toString(),
        title: title.trim(),
        content: content.trim(),
        createdAt: now,
        updatedAt: now,
      ),
    );
    notifyListeners();
    await _save();
  }

  Future<void> updateNote(Note note, String title, String content) async {
    final index = _notes.indexWhere((item) => item.id == note.id);
    if (index == -1) return;
    _notes[index] = note.copyWith(
      title: title.trim(),
      content: content.trim(),
      updatedAt: DateTime.now(),
    );
    notifyListeners();
    await _save();
  }

  Future<void> deleteNote(String id) async {
    _notes.removeWhere((note) => note.id == id);
    notifyListeners();
    await _save();
  }

  Future<void> restoreNote(Note note) async {
    if (_notes.any((item) => item.id == note.id)) return;
    _notes.add(note);
    notifyListeners();
    await _save();
  }

  void setQuery(String query) {
    _query = query;
    notifyListeners();
  }
}
