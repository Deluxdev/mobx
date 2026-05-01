// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'flash_deal_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, library_prefixes, unused_element, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$FlashDealStore on _FlashDealStore, Store {
  Computed<List<FlashProduct>>? _$produtosAtuaisComputed;

  @override
  List<FlashProduct> get produtosAtuais => (_$produtosAtuaisComputed ??=
          Computed<List<FlashProduct>>(() => super.produtosAtuais,
              name: '_FlashDealStore.produtosAtuais'))
      .value;
  Computed<String>? _$tempoFormatadoComputed;

  @override
  String get tempoFormatado =>
      (_$tempoFormatadoComputed ??= Computed<String>(() => super.tempoFormatado,
              name: '_FlashDealStore.tempoFormatado'))
          .value;

  late final _$segundosRestantesAtom =
      Atom(name: '_FlashDealStore.segundosRestantes', context: context);

  @override
  int get segundosRestantes {
    _$segundosRestantesAtom.reportRead();
    return super.segundosRestantes;
  }

  @override
  set segundosRestantes(int value) {
    _$segundosRestantesAtom.reportWrite(value, super.segundosRestantes, () {
      super.segundosRestantes = value;
    });
  }

  late final _$indiceConjuntoAtom =
      Atom(name: '_FlashDealStore.indiceConjunto', context: context);

  @override
  int get indiceConjunto {
    _$indiceConjuntoAtom.reportRead();
    return super.indiceConjunto;
  }

  @override
  set indiceConjunto(int value) {
    _$indiceConjuntoAtom.reportWrite(value, super.indiceConjunto, () {
      super.indiceConjunto = value;
    });
  }

  late final _$_FlashDealStoreActionController =
      ActionController(name: '_FlashDealStore', context: context);

  @override
  void _iniciarTimer() {
    final _$actionInfo = _$_FlashDealStoreActionController.startAction(
        name: '_FlashDealStore._iniciarTimer');
    try {
      return super._iniciarTimer();
    } finally {
      _$_FlashDealStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void _proximoConjunto() {
    final _$actionInfo = _$_FlashDealStoreActionController.startAction(
        name: '_FlashDealStore._proximoConjunto');
    try {
      return super._proximoConjunto();
    } finally {
      _$_FlashDealStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
segundosRestantes: ${segundosRestantes},
indiceConjunto: ${indiceConjunto},
produtosAtuais: ${produtosAtuais},
tempoFormatado: ${tempoFormatado}
    ''';
  }
}
