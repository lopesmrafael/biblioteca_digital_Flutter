import 'package:flutter/material.dart';

class UserPage extends StatelessWidget {
  const UserPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Perfil do Usuário")),
      body: const Center(
        child: Text("Informações do Usuário", style: TextStyle(fontSize: 20)),
      ),
    );
  }
}
