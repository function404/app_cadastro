import 'package:flutter/material.dart';
import 'screens/cadastro_screen.dart';

void main() {
  runApp(const AppFormularioUX());
}

class AppFormularioUX extends StatefulWidget {
  const AppFormularioUX({super.key});

  @override
  State<AppFormularioUX> createState() => _AppFormularioUXState();
}

class _AppFormularioUXState extends State<AppFormularioUX> {
  bool _modoNoturno = false;

  void _alternarTema() {
    setState(() {
      _modoNoturno = !_modoNoturno;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Formulário UX',
      theme: _modoNoturno
          ? ThemeData.dark().copyWith(
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo, brightness: Brightness.dark),
              appBarTheme: AppBarTheme(backgroundColor: Colors.indigo, foregroundColor: Colors.white, elevation: 0),
              inputDecorationTheme: const InputDecorationTheme(
                focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.indigoAccent, width: 2.0)),
                floatingLabelStyle: TextStyle(color: Colors.indigoAccent),
              ),
            )
          : ThemeData.light().copyWith(
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
              appBarTheme: const AppBarTheme(backgroundColor: Colors.indigo, foregroundColor: Colors.white, elevation: 0),
              inputDecorationTheme: const InputDecorationTheme(
                focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.indigo, width: 2.0)),
                floatingLabelStyle: TextStyle(color: Colors.indigo),
              ),
            ),
      home: CadastroScreen(
        modoNoturno: _modoNoturno,
        aoAlternarTema: _alternarTema,
      ),
    );
  }
}