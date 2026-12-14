// Classe que representa uma movimentação (receita ou despesa).
class Movimentacao {
  int id;
  String descricao;
  double valor;
  String tipo; // 'receita' ou 'despesa'
  String categoria;

  Movimentacao(this.id, this.descricao, this.valor, this.tipo, this.categoria);

  // Texto usado na hora de listar no terminal.
  @override
  String toString() {
    String sinal = tipo == 'receita' ? '+' : '-';
    return '#$id | $descricao | $sinal ${formatarReal(valor)} | $tipo | $categoria';
  }
}

// Transforma um número em texto no formato de reais. Ex: 10.5 -> R$ 10,50
String formatarReal(double valor) {
  String texto = valor.abs().toStringAsFixed(2).replaceAll('.', ',');
  if (valor < 0) {
    return '-R\$ $texto';
  }
  return 'R\$ $texto';
}
