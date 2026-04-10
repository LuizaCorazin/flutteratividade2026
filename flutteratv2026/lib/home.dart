import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  final String nome;
  final String idade;

  const Home({super.key, required this.nome, required this.idade});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          "Olá, $nome!\nVocê tem $idade anos.",
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}
