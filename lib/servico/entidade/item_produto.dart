import 'dart:math' as math;

import 'package:mobx/mobx.dart';

part 'item_produto.g.dart';

class ItemProduto = ItemProdutoBase with _$ItemProduto;

abstract class ItemProdutoBase with Store {
  static const imagemUnica =
      'https://http2.mlstatic.com/D_NQ_NP_2X_979399-MLB54985857265_042023-F.webp';

  final math.Random _random = math.Random();

  @observable
  String nomeProduto = '';

  @observable
  String categoriaProduto = '';

  @observable
  bool ofertaRelampago = false;

  @observable
  String imagemProduto = imagemUnica;

  @observable
  double precoOriginalProduto = 0;

  @observable
  int descontoPercentualProduto = 0;

  @computed
  double get precoFinalProduto {
    final valor = precoOriginalProduto * (1 - descontoPercentualProduto / 100);
    return double.parse(valor.toStringAsFixed(2));
  }

  @action
  void cadastrarProduto({
    required String nome,
    required String categoria,
    required bool relampago,
  }) {
    nomeProduto = nome;
    categoriaProduto = categoria;
    ofertaRelampago = relampago;
    imagemProduto = imagemUnica;
    atualizarPrecoProduto();
  }

  @action
  void atualizarPrecoProduto() {
    final precoBase = ofertaRelampago ? 80 : 50;
    final limitePreco = ofertaRelampago ? 620 : 650;
    final limiteDesconto = ofertaRelampago ? 56 : 51;
    final novoPreco = precoBase + _random.nextInt(limitePreco) + _random.nextDouble();

    precoOriginalProduto = double.parse(novoPreco.toStringAsFixed(2));
    descontoPercentualProduto = 10 + _random.nextInt(limiteDesconto);
    imagemProduto = imagemUnica;
  }
}
