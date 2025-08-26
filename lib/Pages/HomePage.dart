import 'package:flutter/material.dart';
import 'package:biblioteca_digital/Pages/DetailsBook.dart';
import 'package:biblioteca_digital/Pages/LivrosReservados.dart';
import 'package:biblioteca_digital/Pages/Login.page.dart';
import '../../Models/Livro.dart';
import '../Models/LivroReservado.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required String usuario});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<LivroReservado> livrosReservados = [];
  final List<Livro> livros = [
    Livro(
      id: 10,
      titulo: 'O Nome do Vento',
      autor: 'Patrick Rothfuss',
      isbn: '9788576575254',
      anoPublicacao: 2007,
      categoria: 'Fantasia',
      disponivel: true,
      descricao: 'A história do lendário mago Kvothe contada por ele mesmo.',
      imagemUrl: 'https://images-na.ssl-images-amazon.com/images/I/91dSMhdIzFL.jpg',
    ),
    Livro(
      id: 11,
      titulo: '2001: Uma Odisseia no Espaço',
      autor: 'Arthur C. Clarke',
      isbn: '9780553382563',
      anoPublicacao: 1968,
      categoria: 'Ficção Científica',
      disponivel: true,
      descricao: 'Um épico de exploração espacial e inteligência artificial.',
      imagemUrl: 'https://images-na.ssl-images-amazon.com/images/I/81ko3EaqpUL.jpg',
    ),
    Livro(
      id: 12,
      titulo: 'A História do Século XX',
      autor: 'Eric Hobsbawm',
      isbn: '9788571642760',
      anoPublicacao: 1994,
      categoria: 'História e Cultura',
      disponivel: true,
      descricao: 'Um panorama da história mundial durante o século XX.',
      imagemUrl: 'https://images-na.ssl-images-amazon.com/images/I/91Mw+6XIkHL.jpg',
    ),
  ];

  void newBook() {
    final tituloController = TextEditingController();
    final autorController = TextEditingController();
    final anoController = TextEditingController();
    final isbnController = TextEditingController();
    final categoriaController = TextEditingController();
    final descricaoController = TextEditingController();
    final imagemUrlController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Adicionar Novo Livro'),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(controller: tituloController, decoration: const InputDecoration(labelText: 'Título')),
              TextField(controller: autorController, decoration: const InputDecoration(labelText: 'Autor')),
              TextField(controller: anoController, decoration: const InputDecoration(labelText: 'Ano'), keyboardType: TextInputType.number),
              TextField(controller: isbnController, decoration: const InputDecoration(labelText: 'ISBN')),
              TextField(controller: categoriaController, decoration: const InputDecoration(labelText: 'Categoria')),
              TextField(controller: descricaoController, decoration: const InputDecoration(labelText: 'Descrição'), maxLines: 3),
              TextField(controller: imagemUrlController, decoration: const InputDecoration(labelText: 'URL da Imagem')),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
          ElevatedButton(
            onPressed: () {
              final novoLivro = Livro(
                id: livros.isNotEmpty ? livros.map((l) => l.id!).reduce((a, b) => a > b ? a : b) + 1 : 1,
                titulo: tituloController.text,
                autor: autorController.text,
                anoPublicacao: int.tryParse(anoController.text) ?? 0,
                isbn: isbnController.text,
                categoria: categoriaController.text,
                descricao: descricaoController.text,
                imagemUrl: imagemUrlController.text.isNotEmpty ? imagemUrlController.text : null,
                disponivel: true,
              );
              setState(() => livros.add(novoLivro));
              Navigator.pop(context);
            },
            child: const Text('Adicionar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final categorias = livros.map((livro) => livro.categoria).toSet().toList();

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
          child: ListView(
            padding: const EdgeInsets.symmetric(vertical: 16),
            physics: const BouncingScrollPhysics(),
            children: [
              // Cabeçalho com botão de livros reservados e adicionar novo livro
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Biblioteca Digital', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                    Row(
                      children: [
                        IconButton(
                          icon: Stack(
                            children: [
                              const Icon(Icons.bookmark, color: Colors.white),
                              if (livrosReservados.isNotEmpty)
                                Positioned(
                                  right: 0,
                                  top: 0,
                                  child: Container(
                                    padding: const EdgeInsets.all(2),
                                    decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(6)),
                                    constraints: const BoxConstraints(minWidth: 14, minHeight: 14),
                                    child: Text('${livrosReservados.length}', style: const TextStyle(color: Colors.white, fontSize: 8), textAlign: TextAlign.center),
                                  ),
                                ),
                            ],
                          ),
                          onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => ReservedBooks(livrosReservados: livrosReservados)),
                          ),
                        ),
                        IconButton(icon: const Icon(Icons.bookmark_add, color: Colors.white), onPressed: newBook),
                      ],
                    ),
                  ],
                ),
              ),

              // Listagem de livros por categoria
              ...categorias.map((categoria) {
                final livrosCategoria = livros.where((livro) => livro.categoria == categoria).toList();
                return Padding(
                  padding: const EdgeInsets.only(bottom: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        child: Text(categoria, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
                      ),
                      SizedBox(
                        height: 280,
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          physics: const ClampingScrollPhysics(),
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Row(
                            children: livrosCategoria.map((livro) {
                              return GestureDetector(
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => DetailsBook(
                                      livro: livro,
                                      onReservar: (livroReservado) {
                                        setState(() {
                                          final idx = livros.indexWhere((l) => l.id == livroReservado.id);
                                          if (idx != -1) livros[idx] = livroReservado.copyWith(disponivel: false);
                                          if (!livrosReservados.any((lr) => lr.livro.id == livroReservado.id)) {
                                            livrosReservados.add(LivroReservado(livro: livroReservado, dataReserva: DateTime.now()));
                                          }
                                        });
                                        Navigator.push(context, MaterialPageRoute(builder: (_) => ReservedBooks(livrosReservados: livrosReservados)));
                                      },
                                      onEditar: (livroEditado) {
                                        setState(() {
                                          final idx = livros.indexWhere((l) => l.id == livroEditado.id);
                                          if (idx != -1) livros[idx] = livroEditado;
                                        });
                                      },
                                      onRemover: (livroRemovido) {
                                        setState(() {
                                          livros.removeWhere((l) => l.id == livroRemovido.id);
                                          livrosReservados.removeWhere((lr) => lr.livro.id == livroRemovido.id);
                                        });
                                        Navigator.pop(context);
                                      },
                                    ),
                                  ),
                                ),
                                child: Container(
                                  width: 150,
                                  margin: const EdgeInsets.symmetric(horizontal: 8),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    color: Colors.white,
                                    boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 6))],
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.stretch,
                                    children: [
                                      ClipRRect(
                                        borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                                        child: Image.network(
                                          livro.imagemUrl ?? '',
                                          height: 200,
                                          fit: BoxFit.cover,
                                          errorBuilder: (_, __, ___) => const Icon(Icons.book, size: 80, color: Colors.grey),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Text(
                                          livro.titulo,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF283048)),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                        child: Container(
                                          decoration: BoxDecoration(
                                            color: livro.disponivel ? Colors.green : Colors.orange,
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                          child: Text(
                                            livro.disponivel ? 'Disponível' : 'Reservado',
                                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LoginPage())),
        backgroundColor: const Color(0xFF283048),
        icon: const Icon(Icons.login),
        label: const Text('Entrar'),
      ),
    );
  }
}
