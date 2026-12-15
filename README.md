# 💰 Bolso Certo — Meu Gerenciador Financeiro

**Trilha:** Trilhas Inova — Desenvolvimento Mobile — Desafio 3

**Integrantes:**

- Júlio César Amorim da Rocha
- Victor Hugo Moraes Santos

## Descrição

O Bolso Certo é um gerenciador financeiro que funciona no terminal, feito em
Dart. Com ele dá para anotar receitas e despesas, consultar o que foi
cadastrado e acompanhar o saldo. Os dados ficam só na memória, então somem
quando o programa é fechado.

## Funcionalidades

- Cadastrar receitas e despesas (descrição, valor e categoria), cada uma com um id único
- Listar todas as movimentações
- Filtrar por tipo (receita ou despesa) ou por categoria
- Remover uma movimentação pelo id
- Resumo financeiro: total de receitas, total de despesas, saldo e gastos por categoria
  (com um carregamento simulado usando `Future.delayed`)
- Validação das entradas: valor precisa ser número positivo, descrição e
  categoria não podem ficar vazias, opções e ids inválidos mostram um aviso
  sem fechar o programa

## Como executar

Precisa ter o [Dart SDK](https://dart.dev/get-dart) instalado. Dentro da pasta do projeto:

```bash
dart pub get
dart run
```

Para rodar os testes:

```bash
dart test
```

### Acentos no Windows

O programa usa UTF-8 para ler e exibir textos. Se os acentos ainda aparecerem
incorretos no terminal do Windows, configure a página de código para UTF-8 antes
de executar:

```powershell
chcp 65001
dart run
```

## Organização dos arquivos

- `bin/gerenciador_financeiro.dart` — menu e interação com o usuário
- `lib/movimentacao.dart` — classe `Movimentacao` e função que formata em reais
- `lib/gerenciador_service.dart` — classe `GerenciadorService` com as regras (cadastro, filtros, remoção, totais)
- `lib/entrada.dart` — funções para ler e validar o que é digitado

## Uso de IA

Usamos o Claude (IA da Anthropic) neste projeto.
- **Como ajudou:** a IA ajudou a contruir o README e revisão do código para melhor construção.
