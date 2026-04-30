# Formulário de Cadastro Completo 📝

**Faculdade Senac Joinville** | 2026/1  
**Curso:** Análise e Desenvolvimento de Sistemas - 5ª Fase  
**Disciplina:** Desenvolvimento para Dispositivos Móveis  
**Aluno:** Lincoln Novais Mezzalira

---

## 🎯 Objetivo do Projeto
Aplicativo Flutter desenvolvido para aplicar conceitos avançados de formulários, validação síncrona e assíncrona, gerenciamento de foco e feedback visual, criando uma experiência de usuário (UX) profissional.

## ⚙️ Funcionalidades Implementadas (Requisitos Obrigatórios)
O projeto cumpre todos os requisitos base estipulados na atividade:
* **Gerenciamento de Formulário:** Utilização do widget `Form` em conjunto com `GlobalKey<FormState>` para controle global e submissão dos dados.
* **Campos e Validações Síncronas:** 8 campos validados simultaneamente. 
  * Nome Completo (mín. 3 caracteres).
  * E-mail (formato válido).
  * CPF (14 caracteres).
  * Telefone.
  * Data de Nascimento (verificação de datas reais e idades válidas).
  * Senha (mín. 6 caracteres).
  * Confirmação de Senha.
  * Termos de Uso (Checkbox obrigatório).
* **UX de Navegação:** Implementação de `FocusNode` e `textInputAction.next` em todos os campos, permitindo pular para o próximo input automaticamente através do teclado. Liberação de memória gerenciada adequadamente no `dispose()`.
* **Feedback Visual (SnackBar):** Uso do `ScaffoldMessenger` para exibir alertas flutuantes vermelhos (erro) e verdes (sucesso).
* **Estado de Carregamento (Loading):** Bloqueio do botão de envio e exibição de um `CircularProgressIndicator` durante a simulação (de 2 segundos) da requisição de cadastro.

## ✨ Bônus Implementados
Para enriquecer a aplicação, foram desenvolvidos todos os requisitos bônus:
1. **Validação Assíncrona (+1.5 pontos):** O campo de E-mail aciona um evento `onFocusChange`. Ao sair do campo, simula-se uma busca na base de dados mostrando um `CircularProgressIndicator` no `suffixIcon`. Caso o e-mail já exista (ex: `teste@teste.com`), o campo acusa erro antes mesmo do envio.
2. **Máscaras de Entrada (+1.0 ponto) :** Integração do pacote `mask_text_input_formatter` para formatar CPF e Telefone de forma automática enquanto o usuário digita.
3. **Dialog de Confirmação (+0.5 pontos):** Após o loading de sucesso, um modal `AlertDialog` exibe o resumo dos dados preenchidos. O usuário pode optar por "Editar" (fechando o modal sem perder os dados) ou "Confirmar" (limpando o formulário e resetando a tela).

## 🚀 Como executar o projeto
1. Clone este repositório:
```bash
git clone [https://github.com/function404/app_cadastro](https://github.com/function404/app_cadastro)
```
2. Acesse a pasta do projeto:
```bash
cd app_cadastro
```
3. Instale as dependências (como o pacote de máscaras):
```bash
flutter pub get
```
4. Execute no seu emulador ou dispositivo físico:
```bash
flutter run
```