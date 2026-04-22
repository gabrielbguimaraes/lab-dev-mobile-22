import 'package:ex2/screens/template_screen.dart';
import 'package:flutter/material.dart';

class Tarefa {
  String nome;
  bool completado;
  Prioridade prioridade;

  Tarefa({
    required this.nome,
    this.completado = false,
    this.prioridade = Prioridade.baixa,
  });
}

enum Prioridade { baixa, media, alta }

class TarefasDiariasScreen extends StatefulWidget {
  const TarefasDiariasScreen({super.key});

  @override
  State<TarefasDiariasScreen> createState() => _TarefasDiariasScreenState();
}

class _TarefasDiariasScreenState extends State<TarefasDiariasScreen> {
  late TextEditingController _tarefasController;

  final List<Tarefa> _tarefas = [];
  Prioridade _prioridadeSelecionada = Prioridade.baixa;

  @override
  void initState() {
    super.initState();
    _tarefasController = TextEditingController();
  }

  @override
  void dispose() {
    _tarefasController.dispose();
    super.dispose();
  }

  void _addTarefa(String nome) {
    setState(() {
      _tarefas.add(Tarefa(nome: nome, prioridade: _prioridadeSelecionada));
    });
  }

  void _removeTarefa(int index) {
    setState(() {
      _tarefas.removeAt(index);
    });
  }

  void _markTarefa(Tarefa tarefa, bool value) {
    setState(() {
      tarefa.completado = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return TemplateScreen(
      title: "Exercício 2",
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            TextField(
              controller: _tarefasController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Tarefas',
              ),
            ),

            SizedBox(height: 10),

            Column(
              children: [
                RadioGroup<Prioridade>(
                  groupValue: _prioridadeSelecionada,
                  onChanged: (value) {
                    setState(() {
                      _prioridadeSelecionada = value!;
                    });
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Expanded(
                        child: RadioListTile<Prioridade>(
                          title: Text('Baixa'),
                          value: Prioridade.baixa,
                        ),
                      ),
                      Expanded(
                        child: RadioListTile<Prioridade>(
                          title: Text('Média'),
                          value: Prioridade.media,
                        ),
                      ),
                      Expanded(
                        child: RadioListTile<Prioridade>(
                          title: Text('Alta'),
                          value: Prioridade.alta,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                final text = _tarefasController.text;

                if (text.isNotEmpty) {
                  _addTarefa(text);
                  _tarefasController.clear();
                }
              },
              child: Text('Adicionar'),
            ),

            SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: _tarefas.length,
                itemBuilder: (context, index) {
                  final tarefa = _tarefas[index];

                  return ListTile(
                    leading: Checkbox(
                      value: tarefa.completado,
                      onChanged: (value) => _markTarefa(tarefa, value!),
                    ),
                    title: Text(
                      tarefa.nome,
                      style: TextStyle(
                        decoration: tarefa.completado
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),
                    subtitle: Text(tarefa.prioridade.name),
                    trailing: IconButton(
                      icon: Icon(Icons.delete),
                      onPressed: () => _removeTarefa(index),
                    ),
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
