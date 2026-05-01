import 'dart:async';
import 'package:mobx/mobx.dart';
import '../constants/app_data.dart';
import '../models/product_model.dart';

part 'flash_deal_store.g.dart';

class FlashDealStore = _FlashDealStore with _$FlashDealStore;

abstract class _FlashDealStore with Store {
  _FlashDealStore() {
    _iniciarTimer();
  }

  @observable
  int segundosRestantes = 90;

  @observable
  int indiceConjunto = 0;

  @computed
  List<FlashProduct> get produtosAtuais => 
      indiceConjunto == 0 ? flashProductsSet1 : flashProductsSet2;

  @computed
  String get tempoFormatado {
    final m = (segundosRestantes ~/ 60).toString().padLeft(2, '0');
    final s = (segundosRestantes % 60).toString().padLeft(2, '0');
    return "00:$m:$s";
  }

  Timer? _timer;

  @action
  void _iniciarTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (segundosRestantes > 0) {
        segundosRestantes--;
      } else {
        _proximoConjunto();
      }
    });
  }

  @action
  void _proximoConjunto() {
    indiceConjunto = (indiceConjunto + 1) % 2;
    segundosRestantes = 90;
  }

  void fechar() => _timer?.cancel();
}
