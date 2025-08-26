import 'package:flutter/material.dart';

/// Classe abstrata para servir de base para formulários reutilizáveis.
/// Outras classes devem herdar dela e implementar os métodos obrigatórios.
abstract class FormularioWidget extends StatefulWidget {
  const FormularioWidget({Key? key}) : super(key: key);
}

/// Classe base para o estado de formulários.
/// Define métodos essenciais que as subclasses precisam implementar.
abstract class FormularioWidgetState<T extends FormularioWidget>
    extends State<T> {
  /// Chave global para manipular o estado do formulário.
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  /// Deve validar os campos do formulário.
  bool validar();

  /// Deve limpar o formulário e redefinir os campos.
  void limpar();

  /// Deve salvar os dados preenchidos.
  Future<void> salvar();

  /// Método auxiliar para mostrar mensagens de feedback.
  void mostrarMensagem(String mensagem, {bool erro = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensagem),
        backgroundColor: erro ? Colors.red : Colors.green,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  /// Builder padrão que as subclasses podem usar como base.
  /// Recebe um widget filho para o conteúdo do formulário.
  Widget buildFormulario({
    required String titulo,
    required List<Widget> campos,
    bool exibirBotoesPadrao = true,
    VoidCallback? onCancelar,
    bool isProcessando = false,
  }) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(titulo, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 16),
              ...campos,
              if (exibirBotoesPadrao) ...[
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    if (onCancelar != null)
                      TextButton(
                        onPressed: isProcessando ? null : onCancelar,
                        child: const Text('Cancelar'),
                      ),
                    const SizedBox(width: 16),
                    TextButton(
                      onPressed: isProcessando ? null : limpar,
                      child: const Text('Limpar'),
                    ),
                    const SizedBox(width: 16),
                    ElevatedButton(
                      onPressed: isProcessando ? null : salvar,
                      child: isProcessando
                          ? const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                ),
                                SizedBox(width: 8),
                                Text('Salvando...'),
                              ],
                            )
                          : const Text('Salvar'),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
