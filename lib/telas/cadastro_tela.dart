import 'package:flutter/material.dart';
import '../modelos/usuario_model.dart';
import '../servicos/usuario_service.dart';

class CadastroTela extends StatefulWidget {
  const CadastroTela({super.key});

  @override
  State<CadastroTela> createState() => _CadastroTelaState();
}

class _CadastroTelaState extends State<CadastroTela> {
  final nomeController = TextEditingController();
  final emailController = TextEditingController();
  final senhaController = TextEditingController();

  void cadastrar() {
    final usuario = Usuario(
      nome: nomeController.text,
      email: emailController.text,
      senha: senhaController.text,
    );

    bool sucesso = UsuarioService.cadastrar(usuario);

    if (sucesso) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Usuário cadastrado com sucesso!")),
      );

      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Email já cadastrado")),
      );
    }
  }

  InputDecoration campo(String label) => InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Criar Conta")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              "Cadastro de Usuário",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            TextField(controller: nomeController, decoration: campo("Nome")),
            const SizedBox(height: 12),

            TextField(controller: emailController, decoration: campo("Email")),
            const SizedBox(height: 12),

            TextField(
              controller: senhaController,
              decoration: campo("Senha"),
              obscureText: true,
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: cadastrar,
                child: const Text("Cadastrar"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}