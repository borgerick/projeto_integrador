import 'package:flutter/material.dart';
import '../modelos/jogo_model.dart';
import '../servicos/jogo_service.dart';

class DetalheJogoTela extends StatefulWidget {
  const DetalheJogoTela({super.key});

  @override
  State<DetalheJogoTela> createState() => _DetalheJogoTelaState();
}

class _DetalheJogoTelaState extends State<DetalheJogoTela> {
  @override
  Widget build(BuildContext context) {
    final jogo = ModalRoute.of(context)!.settings.arguments as Jogo;

    return Scaffold(
      appBar: AppBar(title: Text(jogo.titulo)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              jogo.titulo,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text("📍 ${jogo.local}"),
            Text("🗓 ${jogo.data}"),
            const SizedBox(height: 12),
            Text(jogo.descricao),
          ],
        ),
      ),
    );
  }
}
