import 'package:flutter/material.dart';
import 'template_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return TemplateScreen(
      title: "Lista 2",
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, '/ex1');
            },
            child: const Text('Exercício 1'),
          ),

          const SizedBox(height: 10),

          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, '/ex2');
            },
            child: const Text('Exercício 2'),
          ),

          const SizedBox(height: 10),

          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, '/ex3');
            },
            child: const Text('Exercício 3'),
          ),

          const SizedBox(height: 10),

          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, '/ex4');
            },
            child: const Text('Exercício 4'),
          ),

          const SizedBox(height: 10),

          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, '/ex5');
            },
            child: const Text('Exercício 5'),
          ),

          const SizedBox(height: 10),

          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, '/ex6');
            },
            child: const Text('Exercício 6'),
          ),

          const SizedBox(height: 10),

          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, '/ex7');
            },
            child: const Text('Exercício 7'),
          ),

          const SizedBox(height: 10),

          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, '/ex8');
            },
            child: const Text('Exercício 8'),
          ),

          const SizedBox(height: 10),

          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, '/ex9');
            },
            child: const Text('Exercício 9'),
          ),

          const SizedBox(height: 10),

          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, '/ex10');
            },
            child: const Text('Exercício 10'),
          ),
        ],
      ),
    );
  }
}