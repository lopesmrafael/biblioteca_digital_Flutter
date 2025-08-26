import 'package:flutter/material.dart';
import '../../Models/Livro.dart';

class DetailsBook extends StatefulWidget {
  final Livro livro;
  final void Function(Livro)? onReservar;
  final void Function(Livro)? onEditar;
  final void Function(Livro)? onRemover;

  const DetailsBook({
    Key? key,
    required this.livro,
    this.onReservar,
    this.onEditar,
    this.onRemover,
  }) : super(key: key);

  @override
  State<DetailsBook> createState() => _DetailsBookState();
}

class _DetailsBookState extends State<DetailsBook> {
  late Livro livroAtual;

  @override
  void initState() {
    super.initState();
    livroAtual = widget.livro;
  }

  void _editarLivro() {
    final tituloController = TextEditingController(text: livroAtual.titulo);
    final autorController = TextEditingController(text: livroAtual.autor);
    final anoController =
        TextEditingController(text: livroAtual.anoPublicacao.toString());
    final isbnController = TextEditingController(text: livroAtual.isbn);
    final categoriaController =
        TextEditingController(text: livroAtual.categoria);
    final descricaoController =
        TextEditingController(text: livroAtual.descricao);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Editar Livro'),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                  controller: tituloController,
                  decoration: const InputDecoration(labelText: 'Título')),
              TextField(
                  controller: autorController,
                  decoration: const InputDecoration(labelText: 'Autor')),
              TextField(
                  controller: anoController,
                  decoration: const InputDecoration(labelText: 'Ano'),
                  keyboardType: TextInputType.number),
              TextField(
                  controller: isbnController,
                  decoration: const InputDecoration(labelText: 'ISBN')),
              TextField(
                  controller: categoriaController,
                  decoration: const InputDecoration(labelText: 'Categoria')),
              TextField(
                  controller: descricaoController,
                  decoration: const InputDecoration(labelText: 'Descrição'),
                  maxLines: 3),
            ],
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar')),
          ElevatedButton(
            onPressed: () {
              setState(() {
                livroAtual = livroAtual.copyWith(
                  titulo: tituloController.text,
                  autor: autorController.text,
                  anoPublicacao: int.tryParse(anoController.text),
                  isbn: isbnController.text,
                  categoria: categoriaController.text,
                  descricao: descricaoController.text,
                );
              });
              if (widget.onEditar != null) widget.onEditar!(livroAtual);
              Navigator.pop(context);
            },
            child: const Text('Salvar'),
          ),
          ElevatedButton.icon(
            icon: const Icon(Icons.delete),
            label: const Text('Remover Livro'),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
            onPressed: () {
              if (widget.onRemover != null) widget.onRemover!(livroAtual);
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF283048), Color(0xFF859398)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverAppBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                pinned: true,
                title: Text(livroAtual.titulo,
                    style: const TextStyle(color: Colors.white)),
                iconTheme: const IconThemeData(color: Colors.white),
              ),
              SliverPadding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                sliver: SliverList(
                  delegate: SliverChildListDelegate(
                    [
                      if (livroAtual.imagemUrl != null)
                        ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Image.network(
                            livroAtual.imagemUrl!,
                            width: double.infinity,
                            height: 500,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              height: 220,
                              color: Colors.grey[700],
                              child: const Icon(Icons.book,
                                  size: 80, color: Colors.grey),
                            ),
                          ),
                        ),
                      const SizedBox(height: 20),
                      Text(livroAtual.titulo,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                              color: Colors.white)),
                      const SizedBox(height: 16),
                      Card(
                        color: const Color(0xFF4A6572),
                        elevation: 3,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14)),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 16),
                          child: Column(
                            children: [
                              _infoRow(Icons.person, 'Autor', livroAtual.autor),
                              _infoRow(Icons.calendar_today, 'Ano',
                                  livroAtual.anoPublicacao.toString()),
                              _infoRow(Icons.confirmation_num, 'ISBN',
                                  livroAtual.isbn),
                              _infoRow(Icons.category, 'Categoria',
                                  livroAtual.categoria),
                              _infoRow(Icons.check_circle, 'Disponível',
                                  livroAtual.disponivel ? 'Sim' : 'Não'),
                              _infoRow(
                                  Icons.date_range,
                                  'Cadastro',
                                  livroAtual.dataCadastro
                                      .toLocal()
                                      .toString()
                                      .split(' ')[0]),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text('Descrição',
                            style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                                color: Colors.white70)),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFF4A6572),
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                spreadRadius: 1,
                                blurRadius: 8)
                          ],
                        ),
                        child: Text(
                          livroAtual.descricao.isNotEmpty
                              ? livroAtual.descricao
                              : 'Nenhuma descrição disponível.',
                          style: const TextStyle(
                              fontSize: 16, color: Colors.white70, height: 1.4),
                        ),
                      ),
                      const SizedBox(height: 32),
                      SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton.icon(
                          icon: const Icon(Icons.bookmark_add, size: 28),
                          label: const Text('Reservar',
                              style: TextStyle(
                                  fontSize: 20, fontWeight: FontWeight.bold)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                const Color.fromARGB(255, 176, 145, 228),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                            elevation: 4,
                            shadowColor: Colors.deepPurpleAccent,
                          ),
                          onPressed: livroAtual.disponivel
                              ? () {
                                  if (widget.onReservar != null)
                                    widget.onReservar!(livroAtual);
                                }
                              : null,
                        ),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton.icon(
                          icon: const Icon(Icons.edit, size: 28),
                          label: const Text('Editar Livro',
                              style: TextStyle(
                                  fontSize: 20, fontWeight: FontWeight.bold)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                const Color.fromARGB(255, 176, 145, 228),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                            elevation: 4,
                            shadowColor: Colors.deepPurpleAccent,
                          ),
                          onPressed: _editarLivro,
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, color: Colors.white70, size: 20),
          const SizedBox(width: 8),
          Text('$label: ',
              style: const TextStyle(
                  color: Colors.white70, fontWeight: FontWeight.bold)),
          Expanded(
              child:
                  Text(value, style: const TextStyle(color: Colors.white70))),
        ],
      ),
    );
  }
}
