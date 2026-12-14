import 'movimentacao.dart';

// Serviço com as regras do gerenciador financeiro.
// Tudo fica guardado em memória, dentro da lista.
class GerenciadorService {
  List<Movimentacao> movimentacoes = [];
  int proximoId = 1;

  // Cadastra uma movimentação nova. Se algum dado estiver errado, lança um erro
  // que é tratado com try/catch lá no menu.
  Movimentacao cadastrar(
    String descricao,
    double valor,
    String tipo,
    String categoria,
  ) {
    descricao = descricao.trim();
    categoria = categoria.trim().toLowerCase();

    if (descricao.isEmpty) {
      throw FormatException('A descrição não pode ficar vazia.');
    }
    if (categoria.isEmpty) {
      throw FormatException('A categoria não pode ficar vazia.');
    }
    if (tipo != 'receita' && tipo != 'despesa') {
      throw FormatException('O tipo precisa ser receita ou despesa.');
    }
    if (valor.isNaN || valor.isInfinite || valor <= 0) {
      throw FormatException('O valor precisa ser um número positivo.');
    }

    Movimentacao nova = Movimentacao(
      proximoId,
      descricao,
      valor,
      tipo,
      categoria,
    );
    movimentacoes.add(nova);
    proximoId++;
    return nova;
  }

  List<Movimentacao> filtrarPorTipo(String tipo) {
    return movimentacoes.where((m) => m.tipo == tipo).toList();
  }

  List<Movimentacao> filtrarPorCategoria(String categoria) {
    categoria = categoria.trim().toLowerCase();
    return movimentacoes.where((m) => m.categoria == categoria).toList();
  }

  // Remove pelo id. Se não achar, lança um erro.
  Movimentacao remover(int id) {
    for (int i = 0; i < movimentacoes.length; i++) {
      if (movimentacoes[i].id == id) {
        return movimentacoes.removeAt(i);
      }
    }
    throw StateError('Não existe movimentação com o id $id.');
  }

  double totalReceitas() {
    double total = 0;
    for (var m in movimentacoes) {
      if (m.tipo == 'receita') {
        total += m.valor;
      }
    }
    return total;
  }

  double totalDespesas() {
    double total = 0;
    for (var m in movimentacoes) {
      if (m.tipo == 'despesa') {
        total += m.valor;
      }
    }
    return total;
  }

  double saldo() {
    return totalReceitas() - totalDespesas();
  }

  // Agrupa as despesas em um Map: categoria -> total gasto.
  Map<String, double> gastosPorCategoria() {
    Map<String, double> gastos = {};
    for (var m in movimentacoes) {
      if (m.tipo == 'despesa') {
        gastos[m.categoria] = (gastos[m.categoria] ?? 0) + m.valor;
      }
    }
    return gastos;
  }

  // Simula um carregamento demorado (como se buscasse os dados em um servidor)
  // e depois devolve os gastos por categoria.
  Future<Map<String, double>> carregarResumo() async {
    await Future.delayed(Duration(seconds: 2));
    return gastosPorCategoria();
  }
}
