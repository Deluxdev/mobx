// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, library_prefixes, unused_element, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$CartStore on _CartStore, Store {
  late final _$totalItensAtom = Atom(
    name: '_CartStore.totalItens',
    context: context,
  );

  @override
  int get totalItens {
    _$totalItensAtom.reportRead();
    return super.totalItens;
  }

  @override
  set totalItens(int value) {
    _$totalItensAtom.reportWrite(value, super.totalItens, () {
      super.totalItens = value;
    });
  }

  late final _$_CartStoreActionController = ActionController(
    name: '_CartStore',
    context: context,
  );

  @override
  void adicionar() {
    final _$actionInfo = _$_CartStoreActionController.startAction(
      name: '_CartStore.adicionar',
    );
    try {
      return super.adicionar();
    } finally {
      _$_CartStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void limpar() {
    final _$actionInfo = _$_CartStoreActionController.startAction(
      name: '_CartStore.limpar',
    );
    try {
      return super.limpar();
    } finally {
      _$_CartStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
totalItens: ${totalItens}
    ''';
  }
}
