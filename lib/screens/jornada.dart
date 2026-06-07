import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:signature/signature.dart';
import '../models/jornada_entry.dart';
import '../models/atividade_entry.dart';
import '../services/db_helper.dart';

class JornadaScreen extends StatefulWidget {
  @override
  _JornadaScreenState createState() => _JornadaScreenState();
}

class _JornadaScreenState extends State<JornadaScreen> {
  final _formKey = GlobalKey<FormState>();
  final motoristaCtrl = TextEditingController();
  final placaCtrl = TextEditingController();
  final kmInitCtrl = TextEditingController();
  final kmEndCtrl = TextEditingController();
  final obsCtrl = TextEditingController();
  DateTime data = DateTime.now();

  final SignatureController _signatureController =
      SignatureController(penStrokeWidth: 2, penColor: Colors.black);

  final List<String> _atividadesBase = [
    'Tempo de direção Início Viagem',
    'Tempo de direção',
    'Final',
    'Carga/Descarga',
    'Almoço',
    'Janta',
    'Pernoite',
    'Pátio sem Viagem',
    'Diversos',
  ];

  final List<_AtividadeItem> _atividadesAdicionadas = [];
  String? _novaAtividade;
  TimeOfDay? _novoInicio;
  TimeOfDay? _novoFim;

  Duration _totalHoras() {
    Duration total = Duration.zero;
    for (final a in _atividadesAdicionadas) {
      total += a.horas;
    }
    return total;
  }

  Future<void> _pickTime(bool isInicio) async {
    final t =
        await showTimePicker(context: context, initialTime: TimeOfDay.now());
    if (t == null) return;
    setState(() {
      if (isInicio)
        _novoInicio = t;
      else
        _novoFim = t;
    });
  }

  void _adicionarAtividade() {
    if (_novaAtividade == null || _novoInicio == null || _novoFim == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Selecione atividade, início e fim')),
      );
      return;
    }
    setState(() {
      _atividadesAdicionadas.add(_AtividadeItem(
        nome: _novaAtividade!,
        inicio: _novoInicio!,
        fim: _novoFim!,
      ));
      _novaAtividade = null;
      _novoInicio = null;
      _novoFim = null;
    });
  }

  Future<void> _salvarJornada() async {
    if (!_formKey.currentState!.validate()) return;
    if (_atividadesAdicionadas.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Adicione pelo menos uma atividade')),
      );
      return;
    }

    final kmInit = int.tryParse(kmInitCtrl.text) ?? 0;
    final kmEnd = int.tryParse(kmEndCtrl.text) ?? 0;

    final entry = JornadaEntry(
      motorista: motoristaCtrl.text,
      placa: placaCtrl.text,
      kmIni: kmInit,
      kmFim: kmEnd,
      observacoes: obsCtrl.text,
    );

    final db = DBHelper();
    final jornadaId = await db.insertJornada(entry);

    for (final a in _atividadesAdicionadas) {
      final atvEntry = AtividadeEntry(
        jornadaId: jornadaId,
        nome: a.nome,
        inicio:
            '${a.inicio.hour.toString().padLeft(2, '0')}:${a.inicio.minute.toString().padLeft(2, '0')}',
        fim: '${a.fim.hour.toString().padLeft(2, '0')}:${a.fim.minute.toString().padLeft(2, '0')}',
      );
      await db.insertAtividade(atvEntry);
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Jornada salva!')),
    );

    Navigator.pushReplacementNamed(context, '/checklist');
  }

  @override
  void dispose() {
    motoristaCtrl.dispose();
    placaCtrl.dispose();
    kmInitCtrl.dispose();
    kmEndCtrl.dispose();
    obsCtrl.dispose();
    _signatureController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Jornada')),
      body: Column(
        children: [
          Expanded(
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(12, 12, 12, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextFormField(
                        controller: motoristaCtrl,
                        decoration: InputDecoration(labelText: 'Motorista'),
                        validator: (v) =>
                            v == null || v.isEmpty ? 'Campo obrigatório' : null),
                    TextFormField(
                        controller: placaCtrl,
                        decoration: InputDecoration(labelText: 'Placa'),
                        validator: (v) =>
                            v == null || v.isEmpty ? 'Campo obrigatório' : null),
                    TextFormField(
                        controller: kmInitCtrl,
                        decoration: InputDecoration(labelText: 'KM inicial'),
                        keyboardType: TextInputType.number,
                        validator: (v) =>
                            v == null || v.isEmpty ? 'Campo obrigatório' : null),
                    TextFormField(
                        controller: kmEndCtrl,
                        decoration: InputDecoration(labelText: 'KM final'),
                        keyboardType: TextInputType.number,
                        validator: (v) =>
                            v == null || v.isEmpty ? 'Campo obrigatório' : null),
                    SizedBox(height: 8),
                    Text('Data: ${DateFormat.yMd().format(data)}'),
                    SizedBox(height: 16),
                    Text('Atividades do dia:',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                    SizedBox(height: 8),
                    Row(children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: _novaAtividade,
                          items: _atividadesBase
                              .map((a) =>
                                  DropdownMenuItem(value: a, child: Text(a)))
                              .toList(),
                          onChanged: (v) =>
                              setState(() => _novaAtividade = v),
                          decoration: InputDecoration(
                              labelText: 'Atividade', isDense: true),
                        ),
                      ),
                    ]),
                    SizedBox(height: 6),
                    Row(children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => _pickTime(true),
                          child: Text(_novoInicio == null
                              ? 'Início'
                              : _novoInicio!.format(context)),
                        ),
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => _pickTime(false),
                          child: Text(_novoFim == null
                              ? 'Fim'
                              : _novoFim!.format(context)),
                        ),
                      ),
                      SizedBox(width: 8),
                      ElevatedButton.icon(
                        onPressed: _adicionarAtividade,
                        icon: Icon(Icons.add),
                        label: Text('Add'),
                      ),
                    ]),
                    if (_atividadesAdicionadas.isNotEmpty) ...[
                      SizedBox(height: 12),
                      ..._atividadesAdicionadas.asMap().entries.map((e) {
                        final idx = e.key;
                        final a = e.value;
                        return Card(
                          child: ListTile(
                            dense: true,
                            title: Text(a.nome),
                            subtitle: Text(
                                '${a.inicio.format(context)} - ${a.fim.format(context)}  |  ${a.horas.inHours}h${(a.horas.inMinutes % 60).toString().padLeft(2, '0')}'),
                            trailing: IconButton(
                              icon: Icon(Icons.delete, size: 20),
                              onPressed: () => setState(
                                  () => _atividadesAdicionadas.removeAt(idx)),
                            ),
                          ),
                        );
                      }),
                      SizedBox(height: 4),
                      Text(
                        'Total: ${_totalHoras().inHours}h${(_totalHoras().inMinutes % 60).toString().padLeft(2, '0')}',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    ],
                    SizedBox(height: 12),
                    TextFormField(
                        controller: obsCtrl,
                        decoration: InputDecoration(labelText: 'Observações'),
                        maxLines: 3),
                    SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              boxShadow: [
                BoxShadow(
                    color: Colors.black26, blurRadius: 4, offset: Offset(0, -2))
              ],
            ),
            padding: EdgeInsets.fromLTRB(12, 8, 12, 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Assinatura:',
                    style: TextStyle(fontWeight: FontWeight.w500)),
                SizedBox(height: 4),
                Container(
                  height: 100,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    border: Border.all(color: Colors.grey[400]!),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Signature(
                      controller: _signatureController,
                      backgroundColor: Colors.white),
                ),
                SizedBox(height: 6),
                Row(children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => _signatureController.clear(),
                      child: Text('Limpar'),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _salvarJornada,
                      child: Text('Salvar jornada'),
                    ),
                  ),
                ]),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AtividadeItem {
  final String nome;
  final TimeOfDay inicio;
  final TimeOfDay fim;

  _AtividadeItem({
    required this.nome,
    required this.inicio,
    required this.fim,
  });

  Duration get horas {
    final now = DateTime.now();
    final start = DateTime(
        now.year, now.month, now.day, inicio.hour, inicio.minute);
    final end = DateTime(now.year, now.month, now.day, fim.hour, fim.minute);
    return end.difference(start);
  }
}
