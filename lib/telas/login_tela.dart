import 'package:flutter/material.dart';
import '../servicos/usuario_service.dart';

class LoginTela extends StatefulWidget {
  const LoginTela({super.key});

  @override
  State<LoginTela> createState() => _LoginTelaState();
}

class _LoginTelaState extends State<LoginTela> {
  final emailController = TextEditingController();
  final senhaController = TextEditingController();

  void login() {
    bool ok = UsuarioService.login(
      emailController.text,
      senhaController.text,
    );

    if (ok) {
      Navigator.pushReplacementNamed(context, '/principal');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Login inválido")),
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
      appBar: AppBar(title: const Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              "Bem-vindo",
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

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
                onPressed: login,
                child: const Text("Entrar"),
              ),
            ),

            TextButton(
              onPressed: () => Navigator.pushNamed(context, '/cadastro'),
              child: const Text("Criar conta"),
            ),
          ],
        ),
      ),
    );
  }
}