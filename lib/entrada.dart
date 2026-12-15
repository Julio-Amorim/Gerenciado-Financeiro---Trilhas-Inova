import 'dart:convert';
import 'dart:io';

// Funções para ler o que o usuário digita no terminal.

// Mostra a pergunta e devolve o texto digitado (sem espaços nas pontas).
String lerTexto(String pergunta) {
  stdout.write(pergunta);
  String? entrada = stdin.readLineSync(encoding: utf8);
  if (entrada == null) {
    return '';
  }
  return entrada.trim();
}

// Converte o texto digitado em um valor em reais.
// Aceita vírgula ou ponto (ex: 10,50 ou 10.50).
// Lança FormatException se não for um número positivo e finito.
double converterValor(String texto) {
  texto = texto.trim().replaceAll(',', '.');
  double valor;
  try {
    valor = double.parse(texto);
  } catch (e) {
    throw FormatException('"$texto" não é um número válido.');
  }
  if (valor.isNaN || valor.isInfinite) {
    throw FormatException('O valor precisa ser um número finito.');
  }
  if (valor <= 0) {
    throw FormatException('O valor precisa ser maior que zero.');
  }
  return valor;
}
