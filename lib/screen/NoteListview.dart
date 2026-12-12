import 'package:flutter/material.dart';

import '../model/note.dart';
import 'NoteItem.dart';

class Notelistview extends StatelessWidget {
  final List<Note> notes;

  const Notelistview({super.key, required this.notes});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: notes.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 1),
          child: NoteItem(note: notes[index]),
        );
      },
    );
  }
}
