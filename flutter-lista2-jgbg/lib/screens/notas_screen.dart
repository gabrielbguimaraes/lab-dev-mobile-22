import 'package:ex2/screens/template_screen.dart';
import 'package:flutter/material.dart';

class Nota {
  String title;
  String description;

  Nota({
    required this.title,
    required this.description,
  });
}

class NotasScreen extends StatefulWidget {
  const NotasScreen({super.key});

  @override
  State<NotasScreen> createState() => _NotasScreenState();
}

class _NotasScreenState extends State<NotasScreen> {
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  final List<Nota> _notas = [];

  void _addNota(String title, String description) {
    setState(() {
      _notas.add(Nota(title: title, description: description));
    });
  }

  @override
  void initState() {
    super.initState();

    _titleController = TextEditingController();
    _descriptionController = TextEditingController();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TemplateScreen(
      title: 'Exercício 3',
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Título da nota',
              ),
            ),

            SizedBox(height: 10),

            TextField(
              controller: _descriptionController,
              maxLines: 8,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Descrição da nota',
              ),
            ),

            SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                final title = _titleController.text;
                final description = _descriptionController.text;

                if (title.isNotEmpty && description.isNotEmpty) {
                  _addNota(title, description);
                  _titleController.clear();
                  _descriptionController.clear();
                }
              },
              child: Text('Adicionar nota'),
            ),

            SizedBox(height: 10),

            Expanded(
              child: ListView.builder(
                itemCount: _notas.length,
                itemBuilder: (context, index) {
                  final nota = _notas[index];

                  return ExpansionTile(
                    title: Text(nota.title),
                    children: [
                      Padding(
                        padding: EdgeInsets.all(12),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(nota.description),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}