import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseConfig {
  static Future<void> iniciar() async {
    await Supabase.initialize(
      url: 'COLE_SUA_URL_AQUI',
      anonKey: 'COLE_SUA_CHAVE_AQUI',
    );
  }
}