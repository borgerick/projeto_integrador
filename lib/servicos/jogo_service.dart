import '../modelos/jogo_model.dart';
import 'usuario_service.dart';

class JogoService {
  static List<Jogo> jogos = [];

  static String get usuarioAtual =>
      UsuarioService.usuarioLogado?.nome ?? "Usuário";

  static void adicionarJogo(Jogo jogo) {
    jogos.add(jogo);
  }

  static void participar(Jogo jogo) {
    final nome = usuarioAtual;

    if (!jogo.participantes.contains(nome)) {
      jogo.participantes.add(nome);
    }
  }

  static void sair(Jogo jogo) {
    final nome = usuarioAtual;
    jogo.participantes.remove(nome);
  }
}