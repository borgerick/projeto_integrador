import '../modelos/usuario_model.dart';

class UsuarioService {
  static List<Usuario> usuarios = [];

  static Usuario? usuarioLogado;

  static bool cadastrar(Usuario usuario) {
    // verifica se email já existe
    if (usuarios.any((u) => u.email == usuario.email)) {
      return false;
    }

    usuarios.add(usuario);
    return true;
  }

  static bool login(String email, String senha) {
    try {
      final user = usuarios.firstWhere(
        (u) => u.email == email && u.senha == senha,
      );

      usuarioLogado = user;
      return true;
    } catch (e) {
      return false;
    }
  }
}