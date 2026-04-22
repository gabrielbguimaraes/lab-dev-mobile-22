import 'package:ex2/screens/agenda_screen.dart';
import 'package:ex2/screens/catalago_produto_screen.dart';
import 'package:ex2/screens/cidades_screen.dart';
import 'package:ex2/screens/diario_screen.dart';
import 'package:ex2/screens/feedback_screen.dart';
import 'package:ex2/screens/notas_screen.dart';
import 'package:ex2/screens/paises_screen.dart';
import 'package:ex2/screens/preferencias_screen.dart';
import 'package:ex2/screens/tarefas_diarias_screen.dart';
import 'package:flutter/material.dart';
import 'package:ex2/screens/home_screen.dart';
import 'package:ex2/screens/lista_compras_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Atividade 2 - Mobile II',
      initialRoute: '/',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blueAccent,
        ),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          backgroundColor: Colors.lightBlueAccent,
        )
      ),
      routes: {
        '/': (context) => const HomeScreen(),
        '/ex1': (context) => const ListaCompraScreen(),
        '/ex2': (context) => const TarefasDiariasScreen(),
        '/ex3': (context) => const NotasScreen(),
        '/ex4': (context) => const FeedbackScreen(),
        '/ex5': (context) => const PreferencesScreen(),
        '/ex6': (context) => const CidadesScreen(),
        '/ex7': (context) => const PaisesScreen(),
        '/ex8': (context) => const AgendaScreen(),
        '/ex9': (context) => const DiarioScreen(),
        '/ex10': (context) => const CatalogoProdutosScreen(),
      }
    );
  }
}

