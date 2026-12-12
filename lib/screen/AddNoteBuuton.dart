import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../model/note.dart';
import '../provider/notes_provider.dart';
import 'AddTextField.dart';
import 'primary%20color.dart';

class AddNoteBuuton extends StatefulWidget {
  final Note? note;

  const AddNoteBuuton({super.key, this.note});

  @override
  State<AddNoteBuuton> createState() => _AddNoteBuutonState();
}

class _AddNoteBuutonState extends State<AddNoteBuuton> {
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _titleController.text = widget.note?.title ?? '';
    _contentController.text = widget.note?.content ?? '';
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final title = _titleController.text.trim();
    final content = _contentController.text.trim();
    if (title.isEmpty && content.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Write a title or some content first')),
      );
      return;
    }

    final provider = context.read<NotesProvider>();
    if (widget.note == null) {
      await provider.addNote(title, content);
    } else {
      await provider.updateNote(widget.note!, title, content);
    }
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.note != null;
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
          color: Color(0xFF2A2A2A),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                isEditing ? 'Edit Note' : 'Add Note',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              AddFextField(controller: _titleController, hintText: 'Title'),
              const SizedBox(height: 12),
              AddFextField(
                controller: _contentController,
                hintText: 'Content',
                maxLines: 5,
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _save,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: PrimaryColor,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: Text(isEditing ? 'Save Changes' : 'Add Note'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
