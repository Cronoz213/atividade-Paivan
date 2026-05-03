import 'package:mobx/mobx.dart';
import 'package:mobx123/servico/entidade/item_produto.dart';

part 'oferta_relampago.g.dart';

class OfertaRelampago = OfertaRelampagoBase with _$OfertaRelampago;

abstract class OfertaRelampagoBase with Store {
  @observable
  Duration durationContagem = const Duration(hours: 1, minutes: 49, seconds: 59);

  @observable
  ObservableList<ItemProduto> produtos = ObservableList<ItemProduto>();

  @computed
  List<ItemProduto> get produtosRelampago {
    return produtos.where((produto) => produto.ofertaRelampago).toList();
  }

  @computed
  List<ItemProduto> get produtosComuns {
    return produtos.where((produto) => !produto.ofertaRelampago).toList();
  }

  @action
  void carregarProdutos() {
    produtos = ObservableList.of([
      _criarProduto('Aspirador de Po', 'Casa', true),
      _criarProduto('Bolsa Pequena', 'Acessorios', true),
      _criarProduto('Micro-ondas Digital', 'Eletro', true),
      _criarProduto('Bolsa Tiracolo Feminina', 'Acessorios', false),
      _criarProduto('Pneu Esportivo', 'Automotivo', false),
      _criarProduto('Smartwatch', 'Eletronicos', false),
      _criarProduto('Cafeteira Expressa', 'Eletro', false),
      _criarProduto('Mochila Executiva', 'Moda', false),
      _criarProduto('Caixa de Som', 'Eletronicos', false),
    ]);
  }

  @action
  void atualizarProdutos() {
    for (final produto in produtos) {
      produto.atualizarPrecoProduto();
    }
  }

  @action
  void atualizarContagem() {
    if (durationContagem.inSeconds <= 0) {
      durationContagem = const Duration(hours: 1, minutes: 49, seconds: 59);
      atualizarProdutos();
      return;
    }

    durationContagem = Duration(seconds: durationContagem.inSeconds - 1);
  }

  ItemProduto _criarProduto(String nome, String categoria, bool relampago) {
    return ItemProduto()
      ..cadastrarProduto(
        nome: nome,
        categoria: categoria,
        relampago: relampago,
      );
  }
}
