import 'package:flutter/material.dart';
import '../modelos/jogo_model.dart';
import '../servicos/jogo_service.dart';

class ReservarJogoTela extends StatefulWidget {
  const ReservarJogoTela({super.key});

  @override
  State<ReservarJogoTela> createState() => _ReservarJogoTelaState();
}

class _ReservarJogoTelaState extends State<ReservarJogoTela> {
  @override
  Widget build(BuildContext context) {
    final jogo = ModalRoute.of(context)!.settings.arguments as Jogo;

    bool participando = jogo.participantes.contains(JogoService.usuarioAtual);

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
            const SizedBox(height: 20),
            Row(
              children: [
                const Icon(Icons.people),
                const SizedBox(width: 8),
                Text(
                  "Participantes (${jogo.participantes.length})",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: jogo.participantes.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.green.shade200,
                      child: Text(
                        jogo.participantes[index][0],
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                    title: Text(jogo.participantes[index]),
                  );
                },
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: participando ? Colors.red : Colors.green,
                ),
                onPressed: () {
                  setState(() {
                    participando
                        ? JogoService.sair(jogo)
                        : JogoService.participar(jogo);
                  });
                },
                child: Text(
                  participando ? "Sair do jogo" : "Reservar",
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
