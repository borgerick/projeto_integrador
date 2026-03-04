import 'package:flutter/material.dart';
import '../modelos/jogo_model.dart';
import '../servicos/jogo_service.dart';

class CadastrarJogoTela extends StatefulWidget {
  const CadastrarJogoTela({super.key});

  @override
  State<CadastrarJogoTela> createState() => _CadastrarJogoTelaState();
}

class _CadastrarJogoTelaState extends State<CadastrarJogoTela> {
  final tituloController = TextEditingController();
  final descricaoController = TextEditingController();
  final localController = TextEditingController();
  final dataController = TextEditingController();

  DateTime? dataSelecionada;
  Future<void> selecionarData() async {
    DateTime? data = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2024),
      lastDate: DateTime(2100),
    );

    if (data != null) {
      setState(() {
        dataSelecionada = data;
      });
    }
  }

  void salvar() {
    final novoJogo = Jogo(
      titulo: tituloController.text,
      descricao: descricaoController.text,
      local: localController.text,
      data: dataSelecionada == null
          ? ""
          : "${dataSelecionada!.day}/${dataSelecionada!.month}/${dataSelecionada!.year}",
    );

    JogoService.adicionarJogo(novoJogo);
    Navigator.pop(context);
  }

  InputDecoration campo(String label) => InputDecoration(
    labelText: label,
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Cadastrar Jogo")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              "Novo Jogo",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: tituloController,
              decoration: campo("Título"),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: descricaoController,
              decoration: campo("Descrição"),
            ),
            const SizedBox(height: 12),
            TextField(controller: localController, decoration: campo("Local")),
            const SizedBox(height: 12),
            GestureDetector(
              onTap: selecionarData,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  dataSelecionada == null
                      ? "Selecione a data"
                      : "${dataSelecionada!.day}/${dataSelecionada!.month}/${dataSelecionada!.year}",
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: salvar,
                child: const Text("Salvar"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
