import 'package:ex2/screens/template_screen.dart';
import 'package:flutter/material.dart';

class Evento {
  final String nome;
  final DateTime data;
  final TimeOfDay? hora;

  const Evento({required this.nome, required this.data, this.hora});
}

class AgendaScreen extends StatefulWidget {
  const AgendaScreen({super.key});

  @override
  State<AgendaScreen> createState() => _AgendaScreenState();
}

class _AgendaScreenState extends State<AgendaScreen> {
  late TextEditingController _nomeController;
  late TextEditingController _horaController;

  DateTime _dataSelecionada = DateTime.now();
  TimeOfDay? _horaSelecionada;
  final List<Evento> _eventos = [];

  @override
  void initState() {
    super.initState();
    _nomeController = TextEditingController();
    _horaController = TextEditingController();
  }

  @override
  void dispose() {
    _nomeController.dispose();
    _horaController.dispose();
    super.dispose();
  }

  String _formatarData(DateTime data) {
    return '${data.day.toString().padLeft(2, '0')}/'
        '${data.month.toString().padLeft(2, '0')}/'
        '${data.year}';
  }

  String _formatarHora(TimeOfDay hora) {
    return '${hora.hour.toString().padLeft(2, '0')}:'
        '${hora.minute.toString().padLeft(2, '0')}';
  }

  Future<void> _selecionarHora() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _horaSelecionada ?? TimeOfDay.now(),
    );

    if (picked != null) {
      setState(() {
        _horaSelecionada = picked;
        _horaController.text = _formatarHora(picked);
      });
    }
  }

  void _adicionarEvento() {
    final nome = _nomeController.text.trim();

    if (nome.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Por favor, insira o nome do evento.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      _eventos.add(Evento(
        nome: nome,
        data: _dataSelecionada,
        hora: _horaSelecionada,
      ));
      _nomeController.clear();
      _horaController.clear();
      _horaSelecionada = null;
    });
  }

  void _removerEvento(int index) {
    setState(() {
      _eventos.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return TemplateScreen(
      title: 'Agenda de Eventos',
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Selecione a data',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),

                  const SizedBox(height: 8),

                  Card(
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                      side: BorderSide(color: Colors.grey.shade300),
                    ),
                    child: CalendarDatePicker(
                      initialDate: _dataSelecionada,
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2100),
                      onDateChanged: (data) {
                        setState(() {
                          _dataSelecionada = data;
                        });
                      },
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'Nome do evento',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),

                  const SizedBox(height: 8),

                  TextField(
                    controller: _nomeController,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Nome do evento',
                      prefixIcon: Icon(Icons.event),
                    ),
                  ),

                  const SizedBox(height: 16),

                  const Text(
                    'Horário (opcional)',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),

                  const SizedBox(height: 8),

                  TextField(
                    controller: _horaController,
                    readOnly: true,
                    onTap: _selecionarHora,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Horário',
                      prefixIcon: Icon(Icons.access_time),
                      hintText: 'Toque para selecionar',
                    ),
                  ),

                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _adicionarEvento,
                      icon: const Icon(Icons.add),
                      label: const Text('Adicionar Evento'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        textStyle: const TextStyle(fontSize: 16),
                      ),
                    ),
                  ),

                  const SizedBox(height: 28),

                  Row(
                    children: [
                      const Text(
                        'Eventos agendados',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.blue.shade100,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '${_eventos.length}',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: Colors.blue.shade800,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  if (_eventos.isEmpty)
                    Text(
                      'Nenhum evento agendado ainda.',
                      style: TextStyle(color: Colors.grey.shade500),
                    )
                  else
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _eventos.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        final evento = _eventos[index];

                        return Card(
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                            side: BorderSide(color: Colors.grey.shade200),
                          ),
                          child: ListTile(
                            leading: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.blue.shade50,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Icon(
                                Icons.event_note,
                                color: Colors.blue.shade700,
                              ),
                            ),
                            title: Text(
                              evento.nome,
                              style: const TextStyle(fontWeight: FontWeight.w600),
                            ),
                            subtitle: Text(
                              evento.hora != null
                                  ? '${_formatarData(evento.data)} às ${_formatarHora(evento.hora!)}'
                                  : _formatarData(evento.data),
                            ),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete_outline,
                                  color: Colors.red),
                              onPressed: () => _removerEvento(index),
                            ),
                          ),
                        );
                      },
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