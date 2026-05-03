// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'oferta_relampago.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$OfertaRelampago on OfertaRelampagoBase, Store {
  Computed<List<ItemProduto>>? _$produtosRelampagoComputed;

  @override
  List<ItemProduto> get produtosRelampago =>
      (_$produtosRelampagoComputed ??= Computed<List<ItemProduto>>(
        () => super.produtosRelampago,
        name: 'OfertaRelampagoBase.produtosRelampago',
      )).value;
  Computed<List<ItemProduto>>? _$produtosComunsComputed;

  @override
  List<ItemProduto> get produtosComuns =>
      (_$produtosComunsComputed ??= Computed<List<ItemProduto>>(
        () => super.produtosComuns,
        name: 'OfertaRelampagoBase.produtosComuns',
      )).value;

  late final _$durationContagemAtom = Atom(
    name: 'OfertaRelampagoBase.durationContagem',
    context: context,
  );

  @override
  Duration get durationContagem {
    _$durationContagemAtom.reportRead();
    return super.durationContagem;
  }

  @override
  set durationContagem(Duration value) {
    _$durationContagemAtom.reportWrite(value, super.durationContagem, () {
      super.durationContagem = value;
    });
  }

  late final _$produtosAtom = Atom(
    name: 'OfertaRelampagoBase.produtos',
    context: context,
  );

  @override
  ObservableList<ItemProduto> get produtos {
    _$produtosAtom.reportRead();
    return super.produtos;
  }

  @override
  set produtos(ObservableList<ItemProduto> value) {
    _$produtosAtom.reportWrite(value, super.produtos, () {
      super.produtos = value;
    });
  }

  late final _$OfertaRelampagoBaseActionController = ActionController(
    name: 'OfertaRelampagoBase',
    context: context,
  );

  @override
  void carregarProdutos() {
    final _$actionInfo = _$OfertaRelampagoBaseActionController.startAction(
      name: 'OfertaRelampagoBase.carregarProdutos',
    );
    try {
      return super.carregarProdutos();
    } finally {
      _$OfertaRelampagoBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void atualizarProdutos() {
    final _$actionInfo = _$OfertaRelampagoBaseActionController.startAction(
      name: 'OfertaRelampagoBase.atualizarProdutos',
    );
    try {
      return super.atualizarProdutos();
    } finally {
      _$OfertaRelampagoBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void atualizarContagem() {
    final _$actionInfo = _$OfertaRelampagoBaseActionController.startAction(
      name: 'OfertaRelampagoBase.atualizarContagem',
    );
    try {
      return super.atualizarContagem();
    } finally {
      _$OfertaRelampagoBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
durationContagem: ${durationContagem},
produtos: ${produtos},
produtosRelampago: ${produtosRelampago},
produtosComuns: ${produtosComuns}
    ''';
  }
}
