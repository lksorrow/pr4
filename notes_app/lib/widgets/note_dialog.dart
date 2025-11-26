import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/note.dart';
import '../bloc/notes_bloc.dart';

class NoteDialog extends StatefulWidget {
  final Note? note;

  const NoteDialog({super.key, this.note});

  @override
  State<NoteDialog> createState() => _NoteDialogState();
}

class _NoteDialogState extends State<NoteDialog> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.note?.content ?? '');
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.note == null ? 'Новая заметка' : 'Редактировать заметку'),
      content: TextField(
        controller: _controller,
        maxLines: 5,
        decoration: InputDecoration(
          hintText: 'Введите текст заметки...',
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      actions: [
        if (widget.note != null)
          TextButton(
            onPressed: () {
              context.read<NotesBloc>().add(DeleteNote(widget.note!.id));
              Navigator.of(context).pop();
            },
            child: Text(
              'Удалить',
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Отмена'),
        ),
        ElevatedButton(
          onPressed: _saveNote,
          child: const Text('Сохранить'),
        ),
      ],
    );
  }

  void _saveNote() {
    final content = _controller.text.trim();
    if (content.isEmpty) return;

    final notesBloc = context.read<NotesBloc>();
    
    if (widget.note == null) {
      notesBloc.add(AddNote(content));
    } else {
      final updatedNote = widget.note!.copyWith(content: content);
      notesBloc.add(UpdateNote(updatedNote));
    }
    
    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}