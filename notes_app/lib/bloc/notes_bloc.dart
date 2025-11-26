import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../models/note.dart';

part 'notes_event.dart';
part 'notes_state.dart';

class NotesBloc extends Bloc<NotesEvent, NotesState> {
  NotesBloc() : super(NotesState.initial()) {
    on<LoadNotes>((event, emit) {
      emit(state.copyWith(isLoading: false));
    });

    on<AddNote>((event, emit) {
      final newNote = Note(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        content: event.content,
        createdAt: DateTime.now(),
      );
      final newNotes = [...state.notes, newNote];
      final filteredNotes = _filterNotes(newNotes, state.searchQuery);
      
      emit(state.copyWith(
        notes: newNotes,
        filteredNotes: filteredNotes,
      ));
    });

    on<UpdateNote>((event, emit) {
      final newNotes = state.notes.map((note) => 
        note.id == event.note.id ? event.note : note
      ).toList();
      final filteredNotes = _filterNotes(newNotes, state.searchQuery);
      
      emit(state.copyWith(
        notes: newNotes,
        filteredNotes: filteredNotes,
      ));
    });

    on<DeleteNote>((event, emit) {
      final newNotes = state.notes.where((note) => note.id != event.id).toList();
      final filteredNotes = _filterNotes(newNotes, state.searchQuery);
      
      emit(state.copyWith(
        notes: newNotes,
        filteredNotes: filteredNotes,
      ));
    });

    on<SearchNotes>((event, emit) {
      final filteredNotes = _filterNotes(state.notes, event.query);
      
      emit(state.copyWith(
        filteredNotes: filteredNotes,
        searchQuery: event.query,
      ));
    });
  }

  List<Note> _filterNotes(List<Note> notes, String query) {
    if (query.isEmpty) return notes;
    return notes.where((note) => 
      note.content.toLowerCase().contains(query.toLowerCase())
    ).toList();
  }
}