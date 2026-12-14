import 'package:gerenciador_financeiro/gerenciador_financeiro.dart';
import 'package:test/test.dart';

void main() {
  test('saldo e gastos por categoria', () {
    var servico = GerenciadorService();
    servico.cadastrar('Salário', 2000, 'receita', 'salário');
    servico.cadastrar('Mercado', 350.5, 'despesa', 'alimentação');
    servico.cadastrar('Lanche', 20, 'despesa', 'alimentação');

    expect(servico.saldo(), 1629.5);
    expect(servico.gastosPorCategoria()['alimentação'], 370.5);

    servico.remover(2);
    expect(servico.saldo(), 1980);
  });

  test('não aceita dados inválidos', () {
    var servico = GerenciadorService();
    expect(() => servico.cadastrar('', 10, 'despesa', 'lazer'), throwsFormatException);
    expect(() => converterValor('abc'), throwsFormatException);
    expect(() => converterValor('-5'), throwsFormatException);
    expect(() => converterValor('Infinity'), throwsFormatException);
    expect(() => servico.remover(99), throwsStateError);
  });
}
