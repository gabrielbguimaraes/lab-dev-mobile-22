import 'package:ex2/screens/template_screen.dart';
import 'package:flutter/material.dart';

class DiarioScreen extends StatefulWidget {
  const DiarioScreen({super.key});

  @override
  State<DiarioScreen> createState() => _DiarioScreenState();
}

class _DiarioScreenState extends State<DiarioScreen> {
  late TextEditingController _entradaController;

  DateTime _dataSelecionada = DateTime.now();
  final Map<String, String> _entradas = {};

  @override
  void initState() {
    super.initState();
    _entradaController = TextEditingController();
    _carregarEntradaDoDia(_dataSelecionada);
  }

  @override
  void dispose() {
    _entradaController.dispose();
    super.dispose();
  }

  String _chave(DateTime data) =>
      '${data.year}-${data.month.toString().padLeft(2, '0')}-${data.day.toString().padLeft(2, '0')}';

  String _formatarData(DateTime data) {
    const meses = [
      'janeiro', 'fevereiro', 'março', 'abril', 'maio', 'junho',
      'julho', 'agosto', 'setembro', 'outubro', 'novembro', 'dezembro',
    ];
    const dias = [
      'segunda-feira', 'terça-feira', 'quarta-feira',
      'quinta-feira', 'sexta-feira', 'sábado', 'domingo',
    ];
    final diaSemana = dias[data.weekday - 1];
    return '${data.day} de ${meses[data.month - 1]} de ${data.year} ($diaSemana)';
  }

  void _carregarEntradaDoDia(DateTime data) {
    final chave = _chave(data);
    _entradaController.text = _entradas[chave] ?? '';
  }

  void _salvarEntrada() {
    final chave = _chave(_dataSelecionada);
    final texto = _entradaController.text.trim();

    setState(() {
      if (texto.isEmpty) {
        _entradas.remove(chave);
      } else {
        _entradas[chave] = texto;
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          texto.isEmpty ? 'Entrada removida.' : 'Entrada salva!',
        ),
        backgroundColor: texto.isEmpty ? Colors.orange : Colors.green,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  bool _temEntrada(DateTime data) => _entradas.containsKey(_chave(data));

  @override
  Widget build(BuildContext context) {
    final temEntradaHoje = _temEntrada(_dataSelecionada);

    return TemplateScreen(
      title: 'Diário',
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Card(
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(color: Colors.grey.shade300),
                    ),
                    child: Column(
                      children: [
                        _CalendarComIndicadores(
                          dataSelecionada: _dataSelecionada,
                          temEntrada: _temEntrada,
                          onDateChanged: (data) {
                            setState(() {
                              _dataSelecionada = data;
                              _carregarEntradaDoDia(data);
                            });
                          },
                        ),
                        if (_entradas.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 8,
                                  height: 8,
                                  decoration: BoxDecoration(
                                    color: Colors.blue.shade600,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  'Dias com entradas: ${_entradas.length}',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey.shade600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          _formatarData(_dataSelecionada),
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      if (temEntradaHoje)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.blue.shade50,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.blue.shade200),
                          ),
                          child: Text(
                            'Entrada salva',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.blue.shade700,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  TextField(
                    controller: _entradaController,
                    maxLines: 10,
                    decoration: InputDecoration(
                      border: const OutlineInputBorder(),
                      hintText: 'Escreva sobre o seu dia...',
                      alignLabelWithHint: true,
                      filled: true,
                      fillColor: Colors.grey.shade50,
                    ),
                  ),

                  const SizedBox(height: 16),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _salvarEntrada,
                      icon: const Icon(Icons.save_outlined),
                      label: const Text('Salvar entrada'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        textStyle: const TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CalendarComIndicadores extends StatefulWidget {
  final DateTime dataSelecionada;
  final bool Function(DateTime) temEntrada;
  final ValueChanged<DateTime> onDateChanged;

  const _CalendarComIndicadores({
    required this.dataSelecionada,
    required this.temEntrada,
    required this.onDateChanged,
  });

  @override
  State<_CalendarComIndicadores> createState() =>
      _CalendarComIndicadoresState();
}

class _CalendarComIndicadoresState extends State<_CalendarComIndicadores> {
  late DateTime _mesSendoExibido;

  @override
  void initState() {
    super.initState();
    _mesSendoExibido = DateTime(
      widget.dataSelecionada.year,
      widget.dataSelecionada.month,
    );
  }

  List<DateTime> _diasDoMes() {
    final primeiro = DateTime(_mesSendoExibido.year, _mesSendoExibido.month, 1);
    final ultimo =
        DateTime(_mesSendoExibido.year, _mesSendoExibido.month + 1, 0);
    return List.generate(
      ultimo.day,
      (i) => DateTime(primeiro.year, primeiro.month, i + 1),
    );
  }

  void _irParaMesAnterior() {
    setState(() {
      _mesSendoExibido =
          DateTime(_mesSendoExibido.year, _mesSendoExibido.month - 1);
    });
  }

  void _irParaProximoMes() {
    setState(() {
      _mesSendoExibido =
          DateTime(_mesSendoExibido.year, _mesSendoExibido.month + 1);
    });
  }

  String _nomeDoMes(int mes) {
    const meses = [
      'Janeiro', 'Fevereiro', 'Março', 'Abril', 'Maio', 'Junho',
      'Julho', 'Agosto', 'Setembro', 'Outubro', 'Novembro', 'Dezembro',
    ];
    return meses[mes - 1];
  }

  @override
  Widget build(BuildContext context) {
    final dias = _diasDoMes();
    final primeiroDia = dias.first;
    final offsetInicial = primeiroDia.weekday % 7;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: const Icon(Icons.chevron_left),
                onPressed: _irParaMesAnterior,
              ),
              Text(
                '${_nomeDoMes(_mesSendoExibido.month)} ${_mesSendoExibido.year}',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.chevron_right),
                onPressed: _irParaProximoMes,
              ),
            ],
          ),

          const SizedBox(height: 8),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: const [
              _DiaSemanaLabel('D'),
              _DiaSemanaLabel('S'),
              _DiaSemanaLabel('T'),
              _DiaSemanaLabel('Q'),
              _DiaSemanaLabel('Q'),
              _DiaSemanaLabel('S'),
              _DiaSemanaLabel('S'),
            ],
          ),

          const SizedBox(height: 4),

          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              childAspectRatio: 1,
            ),
            itemCount: offsetInicial + dias.length,
            itemBuilder: (context, index) {
              if (index < offsetInicial) return const SizedBox.shrink();

              final dia = dias[index - offsetInicial];
              final selecionado = dia.year == widget.dataSelecionada.year &&
                  dia.month == widget.dataSelecionada.month &&
                  dia.day == widget.dataSelecionada.day;
              final temEntrada = widget.temEntrada(dia);

              return GestureDetector(
                onTap: () => widget.onDateChanged(dia),
                child: Container(
                  margin: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    color: selecionado ? Colors.blue.shade600 : Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Text(
                        '${dia.day}',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: selecionado
                              ? FontWeight.w700
                              : FontWeight.normal,
                          color: selecionado ? Colors.white : Colors.black87,
                        ),
                      ),
                      if (temEntrada)
                        Positioned(
                          bottom: 4,
                          child: Container(
                            width: 5,
                            height: 5,
                            decoration: BoxDecoration(
                              color: selecionado
                                  ? Colors.white
                                  : Colors.blue.shade600,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _DiaSemanaLabel extends StatelessWidget {
  final String label;

  const _DiaSemanaLabel(this.label);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 32,
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: Colors.grey.shade500,
        ),
      ),
    );
  }
}