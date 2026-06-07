import 'package:flutter/material.dart';
import 'screens/login.dart';
import 'screens/jornada.dart';
import 'screens/checklist.dart';

void main() => runApp(NovoDiarioApp());

class NovoDiarioApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Novo Diário',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/',
      routes: {
        '/': (_) => LoginScreen(),
        '/jornada': (_) => JornadaScreen(),
        '/checklist': (_) => ChecklistScreen(),
      },
    );
  }
}
