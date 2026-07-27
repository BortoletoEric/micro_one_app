import 'package:flutter/material.dart';

void main() {
  runApp(const QuickNoteApp());
}

class QuickNoteApp extends StatelessWidget {
  const QuickNoteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'QuickNote',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: const QuickNoteScreen(),
    );
  }
}

// Data Model
class Note {
  final String title;
  final String content;
  final Color categoryColor;
  final String categoryName;
  final DateTime createdAt;

  Note({
    required this.title,
    required this.content,
    required this.categoryColor,
    required this.categoryName,
    required this.createdAt,
  });
}

class QuickNoteScreen extends StatefulWidget {
  const QuickNoteScreen({super.key});

  @override
  State<QuickNoteScreen> createState() => _QuickNoteScreenState();
}

class _QuickNoteScreenState extends State<QuickNoteScreen> {
  // GlobalKey used to efficiently validate both text fields simultaneously.
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();

  final Map<String, Color> _categories = {
    'Green': Colors.green,
    'Red': Colors.red,
    'Blue': Colors.blue,
    'Yellow': Colors.amber,
  };

  late String _selectedCategory;

  // Standard List used for in-memory state as persistence is not required.
  final List<Note> _notes = [];

  @override
  void initState() {
    super.initState();
    _selectedCategory = _categories.keys.first;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  void _saveNote() {
    // Validate before saving to prevent empty or blank notes.
    if (_formKey.currentState!.validate()) {
      setState(() {
        _notes.insert(
          0, // Insert at the top of the list for immediate visibility
          Note(
            title: _titleController.text.trim(),
            content: _contentController.text.trim(),
            categoryColor: _categories[_selectedCategory]!,
            categoryName: _selectedCategory,
            createdAt: DateTime.now(),
          ),
        );
      });

      // Clear inputs and dismiss keyboard to reset the form state.
      _titleController.clear();
      _contentController.clear();
      FocusScope.of(context).unfocus();
    }
  }

  // Manual string padding avoids adding third-party packages like 'intl'.
  String _formatDateTime(DateTime dt) {
    final year = dt.year;
    final month = dt.month.toString().padLeft(2, '0');
    final day = dt.day.toString().padLeft(2, '0');
    final hour = dt.hour.toString().padLeft(2, '0');
    final minute = dt.minute.toString().padLeft(2, '0');
    return '$year-$month-$day $hour:$minute';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('QuickNote'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextFormField(
                    controller: _titleController,
                    decoration: const InputDecoration(
                      labelText: 'Title',
                      border: OutlineInputBorder(),
                    ),
                    maxLines: 1,
                    validator: (value) => value == null || value.trim().isEmpty ? 'Required' : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _contentController,
                    decoration: const InputDecoration(
                      labelText: 'Content',
                      border: OutlineInputBorder(),
                    ),
                    maxLines: 3,
                    validator: (value) => value == null || value.trim().isEmpty ? 'Required' : null,
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: _selectedCategory,
                    decoration: const InputDecoration(
                      labelText: 'Category',
                      border: OutlineInputBorder(),
                    ),
                    items: _categories.keys.map((String category) {
                      return DropdownMenuItem<String>(
                        value: category,
                        child: Row(
                          children: [
                            Icon(Icons.circle, color: _categories[category], size: 16),
                            const SizedBox(width: 8),
                            Text(category),
                          ],
                        ),
                      );
                    }).toList(),
                    onChanged: (String? val) {
                      if (val != null) setState(() => _selectedCategory = val);
                    },
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _saveNote,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text('Save Note'),
                  ),
                ],
              ),
            ),
            const Divider(height: 32, thickness: 1),

            // Conditional rendering provides clear user feedback when empty.
            if (_notes.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 32.0),
                  child: Column(
                    children: [
                      Text('📝', style: TextStyle(fontSize: 48)),
                      SizedBox(height: 8),
                      Text('No notes yet.', style: TextStyle(color: Colors.grey, fontSize: 16)),
                    ],
                  ),
                ),
              )
            else
            // ListView.builder ensures lazy rendering for performance.
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _notes.length,
                itemBuilder: (context, index) {
                  final note = _notes[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 8.0),
                    child: ListTile(
                      leading: Icon(Icons.circle, color: note.categoryColor),
                      title: Text(note.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text(note.content, maxLines: 2, overflow: TextOverflow.ellipsis),
                      trailing: Text(
                        _formatDateTime(note.createdAt),
                        style: const TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}