import 'package:flutter/material.dart';

class LoanPage extends StatelessWidget {
  const LoanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Empréstimo de Livros")),
      body: const Center(
        child: Text("Gerenciar Empréstimos", style: TextStyle(fontSize: 20)),
      ),
    );
  }
}
