import 'dart:convert';
import 'dart:io';

import 'package:gerenciador_financeiro/gerenciador_financeiro.dart';

GerenciadorService servico = GerenciadorService();

Future<void> main() async {
  stdout.encoding = utf8;

  print('==========================================');
  print('     💰 BOLSO CERTO - Gerenciador Financeiro');
  print('==========================================');
  print('Bem-vindo(a)! Aqui você anota suas receitas e');
  print('despesas e acompanha o seu saldo.');

  bool continuar = true;

  while (continuar) {
    mostrarMenu();
    stdout.write('Escolha uma opção: ');
    String? opcao = stdin.readLineSync(encoding: utf8);

    // Se a entrada acabou (Ctrl+D), encerra o programa.
    if (opcao == null) {
      break;
    }

    // O try/catch aqui garante que nenhum erro derruba o programa.
    try {
      switch (opcao.trim()) {
        case '1':
          cadastrar();
          break;
        case '2':
          listar(servico.movimentacoes);
          break;
        case '3':
          filtrar();
          break;
        case '4':
          remover();
          break;
        case '5':
          await mostrarResumo();
          break;
        case '0':
          continuar = false;
          break;
        default:
          print('⚠️  Opção inválida. Digite um número do menu.');
      }
    } catch (e) {
      print('⚠️  Aconteceu um erro inesperado: $e');
    }
  }

  print('\nAté mais! Cuide bem do seu dinheiro. 👋');
}

void mostrarMenu() {
  print('\n------------- MENU -------------');
  print('1 - Cadastrar movimentação');
  print('2 - Consultar movimentações');
  print('3 - Filtrar movimentações');
  print('4 - Remover movimentação');
  print('5 - Resumo financeiro');
  print('0 - Sair');
  print('--------------------------------');
}

void cadastrar() {
  print('\n--- Cadastrar movimentação ---');
  print('1 - Receita');
  print('2 - Despesa');
  String opcaoTipo = lerTexto('Tipo: ');

  String tipo;
  if (opcaoTipo == '1') {
    tipo = 'receita';
  } else if (opcaoTipo == '2') {
    tipo = 'despesa';
  } else {
    print('⚠️  Tipo inválido. Digite 1 ou 2.');
    return;
  }

  try {
    String descricao = lerTexto('Descrição: ');
    if (descricao.isEmpty) {
      throw FormatException('A descrição não pode ficar vazia.');
    }

    double valor = converterValor(lerTexto('Valor (R\$): '));

    print('Sugestões: alimentação, transporte, lazer, moradia, salário...');
    String categoria = lerTexto('Categoria: ');

    Movimentacao nova = servico.cadastrar(descricao, valor, tipo, categoria);
    print('✅ Cadastrado com sucesso!');
    print(nova);
  } on FormatException catch (e) {
    print('⚠️  ${e.message} Nada foi cadastrado.');
  }
}

void listar(List<Movimentacao> lista) {
  if (lista.isEmpty) {
    print('\nNenhuma movimentação encontrada.');
    return;
  }

  print('\n#id | descrição | valor | tipo | categoria');
  for (var m in lista) {
    print(m);
  }
  print('Total: ${lista.length} movimentação(ões).');
}

void filtrar() {
  print('\n--- Filtrar movimentações ---');
  print('1 - Só receitas');
  print('2 - Só despesas');
  print('3 - Por categoria');
  String opcao = lerTexto('Filtro: ');

  if (opcao == '1') {
    listar(servico.filtrarPorTipo('receita'));
  } else if (opcao == '2') {
    listar(servico.filtrarPorTipo('despesa'));
  } else if (opcao == '3') {
    String categoria = lerTexto('Qual categoria? ');
    if (categoria.isEmpty) {
      print('⚠️  A categoria não pode ficar vazia.');
      return;
    }
    listar(servico.filtrarPorCategoria(categoria));
  } else {
    print('⚠️  Filtro inválido.');
  }
}

void remover() {
  print('\n--- Remover movimentação ---');
  String texto = lerTexto('Digite o id: ');

  try {
    int id = int.parse(texto);
    Movimentacao removida = servico.remover(id);
    print('🗑️  Removido: $removida');
    print('Novo saldo: ${formatarReal(servico.saldo())}');
  } on FormatException {
    print('⚠️  O id precisa ser um número inteiro.');
  } on StateError catch (e) {
    print('⚠️  ${e.message}');
  }
}

Future<void> mostrarResumo() async {
  print('\n⏳ Carregando resumo financeiro...');
  Map<String, double> gastos = await servico.carregarResumo();

  print('\n======= RESUMO FINANCEIRO =======');
  print('Receitas: ${formatarReal(servico.totalReceitas())}');
  print('Despesas: ${formatarReal(servico.totalDespesas())}');
  print('Saldo:    ${formatarReal(servico.saldo())}');

  print('\nGastos por categoria:');
  if (gastos.isEmpty) {
    print('  Nenhuma despesa cadastrada.');
  } else {
    gastos.forEach((categoria, total) {
      print('  - $categoria: ${formatarReal(total)}');
    });
  }
  print('=================================');
}
