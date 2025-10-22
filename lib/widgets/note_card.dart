import 'package:flutter/material.dart';
import '../models/note.dart';

class NoteCard extends StatelessWidget {
  final Note note;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const NoteCard({
    super.key,
    required this.note,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: ListTile(
  title: Text(
    note.title,
    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
  ),
  subtitle: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const SizedBox(height: 4),
      Text(
        note.content,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontSize: 14),
      ),
      const SizedBox(height: 4),
      Text(
        'Última edición: ${note.date.day}/${note.date.month}/${note.date.year}',
        style: const TextStyle(fontSize: 12, color: Colors.grey),
      ),
    ],
  ),
  trailing: PopupMenuButton<String>(
    onSelected: (v) {
      if (v == 'edit') onEdit();
      if (v == 'delete') onDelete();
    },
    itemBuilder: (ctx) => const [
      PopupMenuItem(value: 'edit', child: Text('Editar')),
      PopupMenuItem(value: 'delete', child: Text('Eliminar')),
    ],
  ),
),

    );
  }
}
