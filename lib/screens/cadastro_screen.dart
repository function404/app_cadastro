import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

import '../validators/form_validators.dart';

class CadastroScreen extends StatefulWidget {
  final bool modoNoturno;
  final VoidCallback aoAlternarTema;

  const CadastroScreen({super.key, required this.modoNoturno, required this.aoAlternarTema});

  @override
  State<CadastroScreen> createState() => _CadastroScreenState();
}

class _CadastroScreenState extends State<CadastroScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nomeCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _cpfCtrl = TextEditingController();
  final _telCtrl = TextEditingController();
  final _dataCtrl = TextEditingController();
  final _senhaCtrl = TextEditingController();
  final _confirmaCtrl = TextEditingController();

  final _nomeFocus = FocusNode();
  final _emailFocus = FocusNode();
  final _cpfFocus = FocusNode();
  final _telFocus = FocusNode();
  final _dataFocus = FocusNode();
  final _senhaFocus = FocusNode();
  final _confirmaFocus = FocusNode();

  final _cpfMask = MaskTextInputFormatter(mask: '###.###.###-##', filter: {"#": RegExp(r'[0-9]')});
  final _telMask = MaskTextInputFormatter(mask: '(##) #####-####', filter: {"#": RegExp(r'[0-9]')});
  final _dataMask = MaskTextInputFormatter(mask: '##/##/####', filter: {"#": RegExp(r'[0-9]')});

  bool _termosAceitos = false;
  bool _enviando = false;
  bool _verificandoEmail = false;
  String? _erroEmailAssincrono;

  @override
  void initState() {
    super.initState();
    _emailFocus.addListener(() {
      if (!_emailFocus.hasFocus && _emailCtrl.text.isNotEmpty) {
        _verificarEmailExistente();
      }
    });
  }

  @override
  void dispose() {
    _nomeCtrl.dispose(); _emailCtrl.dispose(); _cpfCtrl.dispose();
    _telCtrl.dispose(); _dataCtrl.dispose(); _senhaCtrl.dispose(); _confirmaCtrl.dispose();
    
    _nomeFocus.dispose(); _emailFocus.dispose(); _cpfFocus.dispose();
    _telFocus.dispose(); _dataFocus.dispose(); _senhaFocus.dispose(); _confirmaFocus.dispose();
    super.dispose();
  }

  Future<void> _verificarEmailExistente() async {
    setState(() { _verificandoEmail = true; _erroEmailAssincrono = null; });
    await Future.delayed(const Duration(seconds: 1));
    if (!mounted) return;

    setState(() {
      _verificandoEmail = false;
      if (['admin@admin.com', 'teste@teste.com'].contains(_emailCtrl.text)) {
        _erroEmailAssincrono = 'Este e-mail já está em uso!';
      }
    });
  }

  void _mostrarAlerta(String mensagem, Color cor) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensagem, style: const TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: cor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  void _mostrarDialogoConfirmacao() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Confirmar Dados'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Nome: ${_nomeCtrl.text}'),
            Text('E-mail: ${_emailCtrl.text}'),
            Text('CPF: ${_cpfCtrl.text}'),
            Text('Telefone: ${_telCtrl.text}'),
            Text('Nascimento: ${_dataCtrl.text}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Editar', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo, foregroundColor: Colors.white),
            onPressed: () {
              Navigator.pop(ctx);
              _mostrarAlerta('Cadastro finalizado com sucesso!', Colors.green);
              _formKey.currentState!.reset(); 
              _nomeCtrl.clear();
              _emailCtrl.clear();
              _cpfCtrl.clear();
              _telCtrl.clear();
              _dataCtrl.clear();
              _senhaCtrl.clear();
              _confirmaCtrl.clear();
              setState(() => _termosAceitos = false); 
            },
            child: const Text('Confirmar'),
          ),
        ],
      ),
    );
  }

  Future<void> _enviarFormulario() async {
    if (!_termosAceitos) {
      _mostrarAlerta('Você deve aceitar os termos de uso.', Colors.red);
      return;
    }

    if (_erroEmailAssincrono != null) {
      _emailFocus.requestFocus();
      return;
    }

    if (_formKey.currentState!.validate()) {
      setState(() => _enviando = true);
      
      await Future.delayed(const Duration(seconds: 2));
      if (!mounted) return;

      setState(() => _enviando = false);
      _mostrarDialogoConfirmacao();
    } else {
      _mostrarAlerta('Corrija os erros do formulário.', Colors.red);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cadastro de Usuário'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(widget.modoNoturno ? Icons.light_mode : Icons.dark_mode),
            onPressed: widget.aoAlternarTema,
          )
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: widget.modoNoturno 
                          ? [Colors.indigo, Colors.black87] 
                          : [Colors.indigo, Colors.indigoAccent],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.15),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      const CircleAvatar(
                        radius: 40,
                        backgroundColor: Colors.white,
                        child: Icon(Icons.person_add_alt_1, size: 40, color: Colors.indigo),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Nova Conta',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Preencha as informações abaixo para se cadastrar em nossa plataforma.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white.withValues(alpha: 0.9),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                
                TextFormField(
                  controller: _nomeCtrl,
                  focusNode: _nomeFocus,
                  decoration: const InputDecoration(labelText: 'Nome Completo', prefixIcon: Icon(Icons.person), border: OutlineInputBorder()),
                  keyboardType: TextInputType.name,
                  textInputAction: TextInputAction.next,
                  onFieldSubmitted: (_) => FocusScope.of(context).requestFocus(_emailFocus),
                  validator: FormValidators.validarNome,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _emailCtrl,
                  focusNode: _emailFocus,
                  decoration: InputDecoration(
                    labelText: 'E-mail',
                    prefixIcon: const Icon(Icons.email),
                    border: const OutlineInputBorder(),
                    errorText: _erroEmailAssincrono,
                    suffixIcon: _verificandoEmail 
                        ? const Padding(padding: EdgeInsets.all(12), child: CircularProgressIndicator(strokeWidth: 2))
                        : null,
                  ),
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  onFieldSubmitted: (_) => FocusScope.of(context).requestFocus(_cpfFocus),
                  validator: FormValidators.validarEmail,
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _cpfCtrl,
                        focusNode: _cpfFocus,
                        inputFormatters: [_cpfMask],
                        decoration: const InputDecoration(labelText: 'CPF', prefixIcon: Icon(Icons.badge), border: OutlineInputBorder()),
                        keyboardType: TextInputType.number,
                        textInputAction: TextInputAction.next,
                        onFieldSubmitted: (_) => FocusScope.of(context).requestFocus(_telFocus),
                        validator: FormValidators.validarCPF,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: TextFormField(
                        controller: _telCtrl,
                        focusNode: _telFocus,
                        inputFormatters: [_telMask],
                        decoration: const InputDecoration(labelText: 'Telefone', prefixIcon: Icon(Icons.phone), border: OutlineInputBorder()),
                        keyboardType: TextInputType.number,
                        textInputAction: TextInputAction.next,
                        onFieldSubmitted: (_) => FocusScope.of(context).requestFocus(_dataFocus),
                        validator: (v) => v!.length < 15 ? 'Inválido' : null,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _dataCtrl,
                  focusNode: _dataFocus,
                  inputFormatters: [_dataMask],
                  decoration: const InputDecoration(
                    labelText: 'Data de Nascimento', 
                    hintText: 'DD/MM/AAAA', 
                    prefixIcon: Icon(Icons.calendar_today), 
                    border: OutlineInputBorder()
                  ),
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.next,
                  onFieldSubmitted: (_) => FocusScope.of(context).requestFocus(_senhaFocus),
                  validator: FormValidators.validarDataNascimento,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _senhaCtrl,
                  focusNode: _senhaFocus,
                  obscureText: true,
                  decoration: const InputDecoration(labelText: 'Senha', prefixIcon: Icon(Icons.lock), border: OutlineInputBorder()),
                  textInputAction: TextInputAction.next,
                  onFieldSubmitted: (_) => FocusScope.of(context).requestFocus(_confirmaFocus),
                  validator: FormValidators.validarSenha,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _confirmaCtrl,
                  focusNode: _confirmaFocus,
                  obscureText: true,
                  decoration: const InputDecoration(labelText: 'Confirmar Senha', prefixIcon: Icon(Icons.lock_outline), border: OutlineInputBorder()),
                  textInputAction: TextInputAction.done,
                  onFieldSubmitted: (_) => _enviarFormulario(),
                  validator: (v) => FormValidators.validarConfirmacao(_senhaCtrl.text, v),
                ),
                const SizedBox(height: 16),
                CheckboxListTile(
                  title: const Text('Aceito os termos de uso e política de privacidade.'),
                  value: _termosAceitos,
                  onChanged: (val) => setState(() => _termosAceitos = val ?? false),
                  controlAffinity: ListTileControlAffinity.leading,
                  contentPadding: EdgeInsets.zero,
                  activeColor: Colors.indigo,
                ),
                const SizedBox(height: 24),
                SizedBox(
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: widget.modoNoturno ? Colors.indigoAccent : Colors.indigo,
                      foregroundColor: widget.modoNoturno ? Colors.indigo : Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: _enviando ? null : _enviarFormulario,
                    child: _enviando
                        ? const CircularProgressIndicator(color: Colors.white)
                        : Text(
                            'Cadastrar',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}