import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'telas/login_tela.dart';
import 'telas/cadastro_tela.dart';
import 'telas/principal_tela.dart';
import 'telas/detalhe_jogo_tela.dart';
import 'telas/cadastrar_jogo_tela.dart';
import 'telas/reservar_jogo_tela.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://vqmuxlrxbirbvczjmdvg.supabase.co',
    anonKey: 'sb_publishable_30RwneE3_ig3IoElGD6eTw_TXcYHtIi',
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App Jogos',
      debugShowCheckedModeBanner: false,
      localizationsDelegates: [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: [Locale('pt', 'BR')],
      initialRoute: '/',
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: Colors.grey[100],
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
      routes: {
        '/': (context) => const LoginTela(),
        '/cadastro': (context) => const CadastroTela(),
        '/principal': (context) => const PrincipalTela(),
        '/detalhe': (context) => const DetalheJogoTela(),
        '/novo_jogo': (context) => const CadastrarJogoTela(),
        '/reserva': (context) => const ReservarJogoTela(),
      },
    );
  }
}
