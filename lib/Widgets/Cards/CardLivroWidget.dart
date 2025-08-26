import 'package:flutter/material.dart';

class CsrdLivroWidget extends StatelessWidget {
  final String titulo;
  final String autor;
  final int anoPublicacao;
  final String categoria;
  final bool disponivel;
  final String? descricao;

  const CsrdLivroWidget({
    Key? key,
    required this.titulo,
    required this.autor,
    required this.anoPublicacao,
    required this.categoria,
    required this.disponivel,
    required this.descricao,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(titulo),
        subtitle: Text('$autor • $categoria • $anoPublicacao'),
        trailing: Icon(
          disponivel ? Icons.check_circle : Icons.remove_circle,
          color: disponivel ? Colors.green : Colors.red,
        ),
      ),
    );
  }
}