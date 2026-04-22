import 'package:ex2/screens/template_screen.dart';
import 'package:flutter/material.dart';

class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({super.key});

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _commentController;

  String? _selectedRating;

  final List<String> _ratings = ['Excelente', 'Bom', 'Regular', 'Ruim'];

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _emailController = TextEditingController();
    _commentController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  void _submitFeedback() {
    final name = _nameController.text;
    final email = _emailController.text;
    final comment = _commentController.text;

    if (name.isEmpty || email.isEmpty || _selectedRating == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Por favor, preencha nome, email e avaliação.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Feedback enviado! Obrigado, $name 🎉',
        ),
        backgroundColor: Colors.green,
      ),
    );

    _nameController.clear();
    _emailController.clear();
    _commentController.clear();
    setState(() {
      _selectedRating = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return TemplateScreen(
      title: 'Formulário de Feedback',
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Nome',
                prefixIcon: Icon(Icons.person_outline),
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Email',
                prefixIcon: Icon(Icons.email_outlined),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'Avalie nosso serviço:',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 8),

            Card(
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
                side: BorderSide(color: Colors.grey.shade300),
              ),
              child: Column(
                children: _ratings.map((rating) {
                  return RadioListTile<String>(
                    title: Text(rating),
                    value: rating,
                    groupValue: _selectedRating,
                    onChanged: (value) {
                      setState(() {
                        _selectedRating = value;
                      });
                    },
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: _commentController,
              maxLines: 6,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Comentários (opcional)',
                alignLabelWithHint: true,
              ),
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _submitFeedback,
                icon: const Icon(Icons.send),
                label: const Text('Enviar Feedback'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  textStyle: const TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}