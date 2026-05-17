import 'package:supabase_flutter/supabase_flutter.dart';

class NoteService {
  final supabase = Supabase.instance.client;

  Future<List<Map<String, dynamic>>> getNotes() async {
    final user = supabase.auth.currentUser;

    final response = await supabase
        .from('notes')
        .select()
        .eq('user_id', user!.id)
        .order('created_at');

    return List<Map<String, dynamic>>.from(response);
  }

  Future<void> addNote({
    required String title,
    required String content,
  }) async {
    final user = supabase.auth.currentUser;

    await supabase.from('notes').insert({
      'title': title,
      'content': content,
      'user_id': user!.id,
    });
  }

  Future<void> updateNote({
    required String id,
    required String title,
    required String content,
  }) async {
    await supabase.from('notes').update({
      'title': title,
      'content': content,
    }).eq('id', id);
  }

  Future<void> deleteNote(String id) async {
    await supabase.from('notes').delete().eq('id', id);
  }
}