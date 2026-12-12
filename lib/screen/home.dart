import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/notes_provider.dart';
import 'AddNoteBuuton.dart';
import 'Custme_appbar.dart';
import 'NoteListview.dart';
import 'primary%20color.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _showSearch = false;
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _toggleSearch() {
    setState(() => _showSearch = !_showSearch);
    if (!_showSearch) {
      _searchController.clear();
      context.read<NotesProvider>().setQuery('');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (context) => const AddNoteBuuton(),
          );
        },
        backgroundColor: PrimaryColor,
        child: const Icon(Icons.add),
      ),
      backgroundColor: const Color(0xFF1F1F1F),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 10),
              Custome_Appbar(onSearchTap: _toggleSearch),
              if (_showSearch) ...[
                const SizedBox(height: 12),
                TextField(
                  controller: _searchController,
                  autofocus: true,
                  cursorColor: PrimaryColor,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    hintText: 'Search notes',
                    hintStyle: TextStyle(color: Colors.white54),
                    prefixIcon: Icon(Icons.search, color: Colors.white54),
                    border: OutlineInputBorder(),
                  ),
                  onChanged: context.read<NotesProvider>().setQuery,
                ),
              ],
              const SizedBox(height: 10),
              Expanded(
                child: Consumer<NotesProvider>(
                  builder: (context, provider, child) {
                    if (!provider.loaded) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    final notes = provider.notes;
                    if (notes.isEmpty) {
                      return Center(
                        child: Text(
                          provider.isSearching
                              ? 'No notes match your search'
                              : 'No notes yet. Tap + to add your first note.',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white54,
                            fontSize: 16,
                          ),
                        ),
                      );
                    }
                    return Notelistview(notes: notes);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
