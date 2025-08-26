import '../../Models/Livro.dart';

class LivroReservado {
  final Livro livro;
  final DateTime dataReserva;

  LivroReservado({required this.livro, required this.dataReserva});

  // Retorna a data de entrega 7 dias após a reserva
  DateTime get dataEntrega => dataReserva.add(const Duration(days: 7));
}
