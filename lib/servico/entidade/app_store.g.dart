// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$AppStore on _AppStoreBase, Store {
  late final _$bannersAtom = Atom(
    name: '_AppStoreBase.banners',
    context: context,
  );

  @override
  ObservableList<BannerItem> get banners {
    _$bannersAtom.reportRead();
    return super.banners;
  }

  @override
  set banners(ObservableList<BannerItem> value) {
    _$bannersAtom.reportWrite(value, super.banners, () {
      super.banners = value;
    });
  }

  late final _$activeBannerAtom = Atom(
    name: '_AppStoreBase.activeBanner',
    context: context,
  );

  @override
  int get activeBanner {
    _$activeBannerAtom.reportRead();
    return super.activeBanner;
  }

  @override
  set activeBanner(int value) {
    _$activeBannerAtom.reportWrite(value, super.activeBanner, () {
      super.activeBanner = value;
    });
  }

  late final _$_AppStoreBaseActionController = ActionController(
    name: '_AppStoreBase',
    context: context,
  );

  @override
  void setActiveBanner(int index) {
    final _$actionInfo = _$_AppStoreBaseActionController.startAction(
      name: '_AppStoreBase.setActiveBanner',
    );
    try {
      return super.setActiveBanner(index);
    } finally {
      _$_AppStoreBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
banners: ${banners},
activeBanner: ${activeBanner}
    ''';
  }
}
