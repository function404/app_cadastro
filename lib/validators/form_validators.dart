class FormValidators {
  static String? validarObrigatorio(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Este campo é obrigatório';
    }
    return null;
  }

  static String? validarNome(String? value) {
    if (value == null || value.trim().length < 3) {
      return 'O nome deve ter pelo menos 3 caracteres';
    }
    return null;
  }

  static String? validarEmail(String? value) {
    if (value == null || !value.contains('@') || !value.contains('.')) {
      return 'Informe um e-mail válido';
    }
    return null;
  }

  static String? validarCPF(String? value) {
    if (value == null || value.length != 14) {
      return 'Informe um CPF válido completo';
    }
    return null;
  }

  static String? validarDataNascimento(String? value) {
    if (value == null || value.length != 10) {
      return 'Informe a data completa (DD/MM/AAAA)';
    }

    final partes = value.split('/');
    if (partes.length != 3) return 'Formato inválido';

    final dia = int.tryParse(partes[0]);
    final mes = int.tryParse(partes[1]);
    final ano = int.tryParse(partes[2]);

    if (dia == null || mes == null || ano == null) return 'Data inválida';

    final dataDigitada = DateTime(ano, mes, dia);

    if (dataDigitada.year != ano || dataDigitada.month != mes || dataDigitada.day != dia) {
      return 'Esta data não existe no calendário';
    }

    final hoje = DateTime.now();

    if (dataDigitada.isAfter(hoje)) {
      return 'A data não pode ser no futuro';
    }

    final idade = hoje.year - dataDigitada.year;
    if (idade > 120) {
      return 'Data inválida. Verifique o ano digitado.';
    }

    return null;
  }

  static String? validarSenha(String? value) {
    if (value == null || value.length < 6) {
      return 'A senha deve ter no mínimo 6 caracteres';
    }
    return null;
  }

  static String? validarConfirmacao(String? senha, String? confirmacao) {
    if (confirmacao == null || confirmacao != senha) {
      return 'As senhas não coincidem';
    }
    return null;
  }
}