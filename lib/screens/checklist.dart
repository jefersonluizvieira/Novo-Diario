import 'package:flutter/material.dart';
import '../services/db_helper.dart';

class ChecklistScreen extends StatefulWidget {
  @override
  _ChecklistScreenState createState() => _ChecklistScreenState();
}

enum Estado { Conforme, NaoConforme, NApplic }

class _ChecklistScreenState extends State<ChecklistScreen> {
  final int itemCount = 51;
  late List<Estado?> respostas;

  @override
  void initState() {
    super.initState();
    respostas = List.filled(itemCount, null);
  }

  Future<void> _salvar() async {
    final db = DBHelper();
    await db.clearChecklist();
    for (int i = 0; i < itemCount; i++) {
      if (respostas[i] != null) {
        await db.insertChecklist(i, respostas[i]!.name);
      }
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Checklist salvo com sucesso!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Checklist')),
      body: ListView.builder(
        itemCount: itemCount,
        itemBuilder: (context, idx) {
          return ListTile(
            title: Text('Item ${idx + 1}'),
            subtitle: Row(children: [
              Expanded(
                child: RadioListTile<Estado>(
                  title: Text('Conforme'),
                  value: Estado.Conforme,
                  groupValue: respostas[idx],
                  onChanged: (v) => setState(() => respostas[idx] = v),
                ),
              ),
              Expanded(
                child: RadioListTile<Estado>(
                  title: Text('Não Conforme'),
                  value: Estado.NaoConforme,
                  groupValue: respostas[idx],
                  onChanged: (v) => setState(() => respostas[idx] = v),
                ),
              ),
              Expanded(
                child: RadioListTile<Estado>(
                  title: Text('N/A'),
                  value: Estado.NApplic,
                  groupValue: respostas[idx],
                  onChanged: (v) => setState(() => respostas[idx] = v),
                ),
              ),
            ]),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.save),
        onPressed: _salvar,
      ),
    );
  }
}
