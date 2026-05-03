// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_produto.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$ItemProduto on ItemProdutoBase, Store {
  Computed<double>? _$precoFinalProdutoComputed;

  @override
  double get precoFinalProduto =>
      (_$precoFinalProdutoComputed ??= Computed<double>(
        () => super.precoFinalProduto,
        name: 'ItemProdutoBase.precoFinalProduto',
      )).value;

  late final _$nomeProdutoAtom = Atom(
    name: 'ItemProdutoBase.nomeProduto',
    context: context,
  );

  @override
  String get nomeProduto {
    _$nomeProdutoAtom.reportRead();
    return super.nomeProduto;
  }

  @override
  set nomeProduto(String value) {
    _$nomeProdutoAtom.reportWrite(value, super.nomeProduto, () {
      super.nomeProduto = value;
    });
  }

  late final _$categoriaProdutoAtom = Atom(
    name: 'ItemProdutoBase.categoriaProduto',
    context: context,
  );

  @override
  String get categoriaProduto {
    _$categoriaProdutoAtom.reportRead();
    return super.categoriaProduto;
  }

  @override
  set categoriaProduto(String value) {
    _$categoriaProdutoAtom.reportWrite(value, super.categoriaProduto, () {
      super.categoriaProduto = value;
    });
  }

  late final _$ofertaRelampagoAtom = Atom(
    name: 'ItemProdutoBase.ofertaRelampago',
    context: context,
  );

  @override
  bool get ofertaRelampago {
    _$ofertaRelampagoAtom.reportRead();
    return super.ofertaRelampago;
  }

  @override
  set ofertaRelampago(bool value) {
    _$ofertaRelampagoAtom.reportWrite(value, super.ofertaRelampago, () {
      super.ofertaRelampago = value;
    });
  }

  late final _$imagemProdutoAtom = Atom(
    name: 'ItemProdutoBase.imagemProduto',
    context: context,
  );

  @override
  String get imagemProduto {
    _$imagemProdutoAtom.reportRead();
    return super.imagemProduto;
  }

  @override
  set imagemProduto(String value) {
    _$imagemProdutoAtom.reportWrite(value, super.imagemProduto, () {
      super.imagemProduto = value;
    });
  }

  late final _$precoOriginalProdutoAtom = Atom(
    name: 'ItemProdutoBase.precoOriginalProduto',
    context: context,
  );

  @override
  double get precoOriginalProduto {
    _$precoOriginalProdutoAtom.reportRead();
    return super.precoOriginalProduto;
  }

  @override
  set precoOriginalProduto(double value) {
    _$precoOriginalProdutoAtom.reportWrite(
      value,
      super.precoOriginalProduto,
      () {
        super.precoOriginalProduto = value;
      },
    );
  }

  late final _$descontoPercentualProdutoAtom = Atom(
    name: 'ItemProdutoBase.descontoPercentualProduto',
    context: context,
  );

  @override
  int get descontoPercentualProduto {
    _$descontoPercentualProdutoAtom.reportRead();
    return super.descontoPercentualProduto;
  }

  @override
  set descontoPercentualProduto(int value) {
    _$descontoPercentualProdutoAtom.reportWrite(
      value,
      super.descontoPercentualProduto,
      () {
        super.descontoPercentualProduto = value;
      },
    );
  }

  late final _$ItemProdutoBaseActionController = ActionController(
    name: 'ItemProdutoBase',
    context: context,
  );

  @override
  void cadastrarProduto({
    required String nome,
    required String categoria,
    required bool relampago,
  }) {
    final _$actionInfo = _$ItemProdutoBaseActionController.startAction(
      name: 'ItemProdutoBase.cadastrarProduto',
    );
    try {
      return super.cadastrarProduto(
        nome: nome,
        categoria: categoria,
        relampago: relampago,
      );
    } finally {
      _$ItemProdutoBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void atualizarPrecoProduto() {
    final _$actionInfo = _$ItemProdutoBaseActionController.startAction(
      name: 'ItemProdutoBase.atualizarPrecoProduto',
    );
    try {
      return super.atualizarPrecoProduto();
    } finally {
      _$ItemProdutoBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
nomeProduto: ${nomeProduto},
categoriaProduto: ${categoriaProduto},
ofertaRelampago: ${ofertaRelampago},
imagemProduto: ${imagemProduto},
precoOriginalProduto: ${precoOriginalProduto},
descontoPercentualProduto: ${descontoPercentualProduto},
precoFinalProduto: ${precoFinalProduto}
    ''';
  }
}
