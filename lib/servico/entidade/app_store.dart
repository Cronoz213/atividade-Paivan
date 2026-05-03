import 'package:mobx/mobx.dart';

part 'app_store.g.dart';

// ignore: library_private_types_in_public_api
class AppStore = _AppStoreBase with _$AppStore;

class BannerItem {
  final String title;
  final String subtitle;
  final String offerText;
  final int accentIndex;

  BannerItem({
    required this.title,
    required this.subtitle,
    required this.offerText,
    required this.accentIndex,
  });
}

abstract class _AppStoreBase with Store {
  @observable
  ObservableList<BannerItem> banners = ObservableList.of([
    BannerItem(
      title: 'RENOVE A\nSUA CASA',
      subtitle: 'ATE\n70% OFF',
      offerText: '5.5',
      accentIndex: 0,
    ),
    BannerItem(
      title: 'OFERTAS\nIMPERDIVEIS',
      subtitle: 'ATE\n60% OFF',
      offerText: 'FULL',
      accentIndex: 1,
    ),
    BannerItem(
      title: 'FRETE GRATIS\nEM CASA',
      subtitle: 'SO\nHOJE',
      offerText: 'TOP',
      accentIndex: 2,
    ),
  ]);

  @observable
  int activeBanner = 0;

  @action
  void setActiveBanner(int index) {
    activeBanner = index % banners.length;
  }
}
