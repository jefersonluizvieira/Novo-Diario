import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import '../models/jornada_entry.dart';
import '../models/atividade_entry.dart';

class DBHelper {
  static final DBHelper _instance = DBHelper._internal();
  factory DBHelper() => _instance;
  DBHelper._internal();

  static Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    final docs = await getApplicationDocumentsDirectory();
    final path = join(docs.path, 'novo_diario.db');
    return await openDatabase(path, version: 2, onCreate: (db, v) async {
      await db.execute(
          '''CREATE TABLE jornada (id INTEGER PRIMARY KEY AUTOINCREMENT, motorista TEXT, placa TEXT, kmIni INTEGER, kmFim INTEGER, observacoes TEXT)''');
      await db.execute(
          '''CREATE TABLE checklist (id INTEGER PRIMARY KEY AUTOINCREMENT, item INTEGER, estado TEXT)''');
      await db.execute(
          '''CREATE TABLE atividades (id INTEGER PRIMARY KEY AUTOINCREMENT, jornada_id INTEGER, nome TEXT, inicio TEXT, fim TEXT, FOREIGN KEY (jornada_id) REFERENCES jornada(id))''');
    }, onUpgrade: (db, oldV, newV) async {
      if (oldV < 2) {
        await db.execute(
            '''CREATE TABLE IF NOT EXISTS atividades (id INTEGER PRIMARY KEY AUTOINCREMENT, jornada_id INTEGER, nome TEXT, inicio TEXT, fim TEXT)''');
      }
    });
  }

  Future<int> insertJornada(JornadaEntry entry) async {
    final d = await db;
    return d.insert('jornada', entry.toMap());
  }

  Future<List<JornadaEntry>> getJornadas() async {
    final d = await db;
    final maps = await d.query('jornada', orderBy: 'id DESC');
    return maps.map((m) => JornadaEntry.fromMap(m)).toList();
  }

  Future<int> insertChecklist(int item, String estado) async {
    final d = await db;
    return d.insert('checklist', {'item': item, 'estado': estado});
  }

  Future<List<Map<String, dynamic>>> getChecklist() async {
    final d = await db;
    return d.query('checklist', orderBy: 'item ASC');
  }

  Future<void> clearChecklist() async {
    final d = await db;
    d.delete('checklist');
  }

  Future<int> insertAtividade(AtividadeEntry entry) async {
    final d = await db;
    return d.insert('atividades', entry.toMap());
  }

  Future<List<AtividadeEntry>> getAtividades(int jornadaId) async {
    final d = await db;
    final maps = await d
        .query('atividades', where: 'jornada_id = ?', whereArgs: [jornadaId]);
    return maps.map((m) => AtividadeEntry.fromMap(m)).toList();
  }
}
