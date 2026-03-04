class Jogo {
  String titulo;
  String local;
  String data;
  String descricao;
  List<String> participantes;

  Jogo({
    required this.titulo,
    required this.local,
    required this.data,
    required this.descricao,
    List<String>? participantes,
  }) : participantes = participantes ?? [];
}