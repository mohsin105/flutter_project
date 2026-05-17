import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../services/note_service.dart';
import '../widgets/note_tile.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final noteService = NoteService();
  final authService = AuthService();

  List<Map<String, dynamic>> notes = [];

  Future<void> loadNotes() async {
    notes = await noteService.getNotes();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    loadNotes();
  }

  void showNoteDialog({Map<String, dynamic>? note}) {
    final titleController = TextEditingController(
      text: note?['title'] ?? '',
    );

    final contentController = TextEditingController(
      text: note?['content'] ?? '',
    );

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: Text(note == null ? 'Add Note' : 'Edit Note'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(labelText: 'Title'),
              ),
              TextField(
                controller: contentController,
                decoration: const InputDecoration(labelText: 'Content'),
              ),
            ],
          ),
          actions: [
            ElevatedButton(
              onPressed: () async {
                if (note == null) {
                  await noteService.addNote(
                    title: titleController.text,
                    content: contentController.text,
                  );
                } else {
                  await noteService.updateNote(
                    id: note['id'],
                    title: titleController.text,
                    content: contentController.text,
                  );
                }

                Navigator.pop(context);
                loadNotes();
              },
              child: const Text('Save'),
            )
          ],
        );
      },
    );
  }

  Future<void> logout() async {
    await authService.logout();

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Notes'),
        actions: [
          IconButton(
            onPressed: logout,
            icon: const Icon(Icons.logout),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: notes.isEmpty
            ? const Center(child: Text('No Notes Yet'))
            : ListView.builder(
                itemCount: notes.length,
                itemBuilder: (context, index) {
                  final note = notes[index];

                  return NoteTile(
                    title: note['title'],
                    content: note['content'],
                    onEdit: () => showNoteDialog(note: note),
                    onDelete: () async {
                      await noteService.deleteNote(note['id']);
                      loadNotes();
                    },
                  );
                },
              ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showNoteDialog(),
        child: const Icon(Icons.add),
      ),
    );
  }
}