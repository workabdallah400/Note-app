import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../model/note.dart';
import '../provider/notes_provider.dart';
import 'AddNoteBuuton.dart';

class NoteItem extends StatelessWidget {
  final Note note;

  const NoteItem({super.key, required this.note});

  static const List<Color> _colors = [
    Color(0xFF8BC34A),
    Color(0xFF62FCD7),
    Color(0xFFFFD54F),
    Color(0xFFFFAB91),
    Color(0xFF90CAF9),
    Color(0xFFCE93D8),
  ];

  String get _date {
    final date = note.updatedAt;
    return '${date.day}/${date.month}/${date.year}';
  }

  Future<void> _delete(BuildContext context) async {
    final provider = context.read<NotesProvider>();
    final messenger = ScaffoldMessenger.of(context);
    await provider.deleteNote(note.id);
    messenger.showSnackBar(
      SnackBar(
        content: const Text('Note deleted'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () => provider.restoreNote(note),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final color = _colors[note.id.hashCode.abs() % _colors.length];
    return Padding(
      padding: const EdgeInsets.only(bottom: 7, top: 7, right: 4),
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (context) => AddNoteBuuton(note: note),
          );
        },
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: color,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 10, bottom: 10),
                child: ListTile(
                  title: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Text(
                      note.title.isEmpty ? 'Untitled' : note.title,
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 25,
                      ),
                    ),
                  ),
                  subtitle: note.content.isEmpty
                      ? null
                      : Padding(
                          padding: const EdgeInsets.only(top: 15, left: 10),
                          child: Text(
                            note.content,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: Colors.black.withValues(alpha: 0.5),
                              fontSize: 22,
                            ),
                          ),
                        ),
                  trailing: IconButton(
                    onPressed: () => _delete(context),
                    icon: const Icon(
                      Icons.delete,
                      color: Colors.black,
                      size: 30,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 12, bottom: 10),
                child: Text(
                  _date,
                  style: const TextStyle(color: Colors.black, fontSize: 10),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
