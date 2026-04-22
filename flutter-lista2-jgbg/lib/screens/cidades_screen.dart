import 'package:ex2/screens/template_screen.dart';
import 'package:flutter/material.dart';

class CidadesScreen extends StatefulWidget {
  const CidadesScreen({super.key});

  @override
  State<CidadesScreen> createState() => _CidadesScreenState();
}

class _CidadesScreenState extends State<CidadesScreen> {
  final List<String> _cidades = [
    'São Paulo',
    'Rio de Janeiro',
    'Brasília',
    'Salvador',
    'Fortaleza',
    'Belo Horizonte',
    'Manaus',
    'Curitiba',
    'Recife',
    'Porto Alegre',
    'Belém',
    'Goiânia',
    'Guarulhos',
    'Campinas',
    'São Luís',
    'São Gonçalo',
    'Maceió',
    'Duque de Caxias',
    'Natal',
    'Teresina',
    'Campo Grande',
    'Nova Iguaçu',
    'São Bernardo do Campo',
    'João Pessoa',
    'Osasco',
    'Santo André',
    'Jaboatão dos Guararapes',
    'Ribeirão Preto',
    'Uberlândia',
    'Contagem',
    'Sorocaba',
    'Aracaju',
    'Feira de Santana',
    'Cuiabá',
    'Joinville',
    'Juiz de Fora',
    'Londrina',
    'Aparecida de Goiânia',
    'Ananindeua',
    'Porto Velho',
    'Florianópolis',
    'Serra',
    'Caxias do Sul',
    'Macapá',
    'Mogi das Cruzes',
    'São José dos Campos',
    'Diadema',
    'Betim',
    'Piracicaba',
    'Jundiaí',
  ];

  String? _cidadeSelecionada;

  @override
  Widget build(BuildContext context) {
    return TemplateScreen(
      title: 'Pesquisa de Cidades',
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Digite o nome de uma cidade:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),

            const SizedBox(height: 12),

            Autocomplete<String>(
              optionsBuilder: (TextEditingValue textEditingValue) {
                if (textEditingValue.text.isEmpty) {
                  return const Iterable<String>.empty();
                }

                return _cidades.where((cidade) {
                  return cidade
                      .toLowerCase()
                      .contains(textEditingValue.text.toLowerCase());
                });
              },
              onSelected: (String cidade) {
                setState(() {
                  _cidadeSelecionada = cidade;
                });
              },
              fieldViewBuilder: (
                context,
                controller,
                focusNode,
                onFieldSubmitted,
              ) {
                return TextField(
                  controller: controller,
                  focusNode: focusNode,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Cidade',
                    prefixIcon: Icon(Icons.search),
                    hintText: 'Ex: São Paulo',
                  ),
                  onChanged: (_) {
                    if (_cidadeSelecionada != null) {
                      setState(() {
                        _cidadeSelecionada = null;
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
                          final cidade = options.elementAt(index);
                          return ListTile(
                            leading: const Icon(Icons.location_city, size: 20),
                            title: Text(cidade),
                            onTap: () => onSelected(cidade),
                          );
                        },
                      ),
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 24),

            if (_cidadeSelecionada != null)
              Card(
                elevation: 0,
                color: Colors.blue.shade50,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                  side: BorderSide(color: Colors.blue.shade200),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Icon(Icons.location_on, color: Colors.blue.shade700),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Cidade selecionada',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.blue.shade600,
                            ),
                          ),
                          Text(
                            _cidadeSelecionada!,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: Colors.blue.shade900,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              )
            else
              Text(
                'Nenhuma cidade selecionada.',
                style: TextStyle(color: Colors.grey.shade500),
              ),
          ],
        ),
      ),
    );
  }
}