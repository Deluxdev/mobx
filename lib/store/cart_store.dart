import 'package:mobx/mobx.dart';

part 'cart_store.g.dart';

final cartStore = CartStore();

class CartStore = _CartStore with _$CartStore;

abstract class _CartStore with Store {
  @observable
  int totalItens = 0;

  @action
  void adicionar() => totalItens++;

  @action
  void limpar() => totalItens = 0;
}
