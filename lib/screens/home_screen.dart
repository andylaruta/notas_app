import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/note_provider.dart';
import '../widgets/note_card.dart';
import 'note_form.dart';
import '../models/note.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<NoteProvider>();
    final notes = provider.notes;

    return Scaffold(
      appBar: AppBar(title: const Text('Notas Rápidas')),
      body: notes.isEmpty
          ? const Center(child: Text('Sin notas aún'))
          : ListView.builder(
              itemCount: notes.length,
              itemBuilder: (ctx, i) {
                final n = notes[i];
                return NoteCard(
                  note: n,
                  onEdit: () async {
                    final result = await Navigator.push<Map<String, String>>(
                      context,
                      MaterialPageRoute(
                        builder: (_) => NoteForm(note: n),
                      ),
                    );
                    if (result != null) {
                      provider.updateNote(n.id, result['title']!, result['content']!);
                    }
                  },
onDelete: () async {
  final confirm = await showDialog<bool>(
    context: context,
    builder: (_) => AlertDialog(
      title: const Text('Eliminar nota'),
      content: const Text('¿Deseas eliminar esta nota?'),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancelar')),
        TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Eliminar')),
      ],
    ),
  );
  if (confirm == true) provider.deleteNote(n.id);
},

                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push<Map<String, String>>(
            context,
            MaterialPageRoute(builder: (_) => const NoteForm()),
          );
          if (result != null) {
            provider.addNote(result['title']!, result['content']!);
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
