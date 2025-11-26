import 'package:flutter/material.dart';

class SearchField extends StatelessWidget {
  final ValueChanged<String> onSearchChanged;

  const SearchField({super.key, required this.onSearchChanged});

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        hintText: 'Поиск заметок...',
        prefixIcon: const Icon(Icons.search),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      onChanged: onSearchChanged,
    );
  }
}