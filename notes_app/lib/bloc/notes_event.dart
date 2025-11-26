part of 'notes_bloc.dart';

@immutable
abstract class NotesEvent {}

class LoadNotes extends NotesEvent {}

class AddNote extends NotesEvent {
  final String content;

  AddNote(this.content);
}

class UpdateNote extends NotesEvent {
  final Note note;

  UpdateNote(this.note);
}

class DeleteNote extends NotesEvent {
  final String id;

  DeleteNote(this.id);
}

class SearchNotes extends NotesEvent {
  final String query;

  SearchNotes(this.query);
}