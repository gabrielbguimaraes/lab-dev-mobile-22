import 'package:ex2/screens/template_screen.dart';
import 'package:flutter/material.dart';

class ItemCompra {
  String nome;
  bool comprado;

  ItemCompra({required this.nome, this.comprado = false});
}

class ListaCompraScreen extends StatefulWidget {
  const ListaCompraScreen({super.key});

  @override
  State<ListaCompraScreen> createState() => _ListaCompraScreenState();
}

class _ListaCompraScreenState extends State<ListaCompraScreen> {
  late TextEditingController _controller;

  final List<ItemCompra> _itens = [];

  void _addItem(String nome) {
    setState(() {
      _itens.add(ItemCompra(nome: nome));
    });
  }

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TemplateScreen(
      title: 'Exercício 1',
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Itens',
              ),
            ),

            SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                final text = _controller.text;

                if (text.isNotEmpty) {
                  _addItem(text);
                  _controller.clear();
                }
              },
              child: Text('Adicionar'),
            ),

            SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: _itens.length,
                itemBuilder: (context, index) {
                  final item = _itens[index];

                  return ListTile(
                    leading: Checkbox(
                      value: item.comprado,
                      onChanged: (value) {
                        setState(() {
                          item.comprado = value!;
                        });
                      },
                    ),
                    title: Text(
                      item.nome,
                      style: TextStyle(
                        decoration: item.comprado
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),
                    trailing: IconButton(
                      icon: Icon(Icons.delete),
                      onPressed: () {
                        setState(() {
                          _itens.removeAt(index);
                        });
                      },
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
