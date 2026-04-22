import 'package:ex2/screens/template_screen.dart';
import 'package:flutter/material.dart';

class Pais {
  final String nome;
  final String capital;

  const Pais({required this.nome, required this.capital});
}

class PaisesScreen extends StatefulWidget {
  const PaisesScreen({super.key});

  @override
  State<PaisesScreen> createState() => _PaisesScreenState();
}

class _PaisesScreenState extends State<PaisesScreen> {
  final List<Pais> _paises = const [
    Pais(nome: 'Brasil', capital: 'Brasília'),
    Pais(nome: 'Argentina', capital: 'Buenos Aires'),
    Pais(nome: 'Chile', capital: 'Santiago'),
    Pais(nome: 'Colômbia', capital: 'Bogotá'),
    Pais(nome: 'Peru', capital: 'Lima'),
    Pais(nome: 'Uruguai', capital: 'Montevidéu'),
    Pais(nome: 'Paraguai', capital: 'Assunção'),
    Pais(nome: 'Venezuela', capital: 'Caracas'),
    Pais(nome: 'Bolívia', capital: 'Sucre'),
    Pais(nome: 'Equador', capital: 'Quito'),
    Pais(nome: 'Estados Unidos', capital: 'Washington D.C.'),
    Pais(nome: 'Canadá', capital: 'Ottawa'),
    Pais(nome: 'México', capital: 'Cidade do México'),
    Pais(nome: 'Portugal', capital: 'Lisboa'),
    Pais(nome: 'Espanha', capital: 'Madrid'),
    Pais(nome: 'França', capital: 'Paris'),
    Pais(nome: 'Itália', capital: 'Roma'),
    Pais(nome: 'Alemanha', capital: 'Berlim'),
    Pais(nome: 'Reino Unido', capital: 'Londres'),
    Pais(nome: 'Japão', capital: 'Tóquio'),
    Pais(nome: 'China', capital: 'Pequim'),
    Pais(nome: 'Índia', capital: 'Nova Délhi'),
    Pais(nome: 'Rússia', capital: 'Moscou'),
    Pais(nome: 'Austrália', capital: 'Camberra'),
    Pais(nome: 'África do Sul', capital: 'Pretória'),
    Pais(nome: 'Egito', capital: 'Cairo'),
    Pais(nome: 'Turquia', capital: 'Ancara'),
    Pais(nome: 'Coreia do Sul', capital: 'Seul'),
    Pais(nome: 'Holanda', capital: 'Amsterdã'),
    Pais(nome: 'Suécia', capital: 'Estocolmo'),
  ];

  Pais? _paisSelecionado;

  @override
  Widget build(BuildContext context) {
    return TemplateScreen(
      title: 'Países e Capitais',
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'País',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),

            const SizedBox(height: 8),

            Autocomplete<Pais>(
              displayStringForOption: (pais) => pais.nome,
              optionsBuilder: (TextEditingValue textEditingValue) {
                if (textEditingValue.text.isEmpty) {
                  return const Iterable<Pais>.empty();
                }
                return _paises.where(
                  (pais) => pais.nome
                      .toLowerCase()
                      .contains(textEditingValue.text.toLowerCase()),
                );
              },
              onSelected: (Pais pais) {
                setState(() {
                  _paisSelecionado = pais;
                });
              },
              fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
                return TextField(
                  controller: controller,
                  focusNode: focusNode,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Pesquisar país',
                    prefixIcon: Icon(Icons.public),
                    hintText: 'Ex: Brasil',
                  ),
                  onChanged: (_) {
                    if (_paisSelecionado != null) {
                      setState(() {
                        _paisSelecionado = null;
                      });
                    }
                  },
                );
              },
              optionsViewBuilder: (context, onSelected, options) {
                return Align(
                  alignment: Alignment.topLeft,
                  child: Material(
                    elevation: 4,
                    borderRadius: BorderRadius.circular(8),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxHeight: 220),
                      child: ListView.builder(
                        padding: EdgeInsets.zero,
                        shrinkWrap: true,
                        itemCount: options.length,
                        itemBuilder: (context, index) {
                          final pais = options.elementAt(index);
                          return ListTile(
                            leading: const Icon(Icons.flag, size: 20),
                            title: Text(pais.nome),
                            onTap: () => onSelected(pais),
                          );
                        },
                      ),
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 24),

            const Text(
              'Capital',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),

            const SizedBox(height: 8),

            TextField(
              readOnly: true,
              decoration: InputDecoration(
                border: const OutlineInputBorder(),
                labelText: 'Capital',
                prefixIcon: const Icon(Icons.location_city),
                hintText: 'Selecione um país acima',
                filled: _paisSelecionado != null,
                fillColor: Colors.blue.shade50,
              ),
              controller: TextEditingController(
                text: _paisSelecionado?.capital ?? '',
              ),
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.blue.shade900,
              ),
            ),
          ],
        ),
      ),
    );
  }
}