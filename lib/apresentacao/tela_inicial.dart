import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:mobx123/servico/entidade/app_store.dart';
import 'package:mobx123/servico/entidade/item_produto.dart';
import 'package:mobx123/servico/entidade/oferta_relampago.dart';

class TelaInicial extends StatefulWidget {
  const TelaInicial({super.key});

  @override
  State<TelaInicial> createState() => _TelaInicialState();
}

class _TelaInicialState extends State<TelaInicial> {
  final store = AppStore();
  final ofertaRelampago = OfertaRelampago();
  late final PageController _bannerController;
  Timer? _bannerTimer;
  Timer? _countdownTimer;

  @override
  void initState() {
    super.initState();
    ofertaRelampago.carregarProdutos();
    _bannerController = PageController(initialPage: 1000);
    _startBannerTimer();
    _startCountdown();
  }

  void _startBannerTimer() {
    _bannerTimer = Timer.periodic(const Duration(milliseconds: 2500), (_) {
      if (!mounted || !_bannerController.hasClients) return;

      final currentPage =
          _bannerController.page?.round() ?? _bannerController.initialPage;
      final nextPage = currentPage + 1;

      _bannerController.animateToPage(
        nextPage,
        duration: const Duration(milliseconds: 420),
        curve: Curves.easeOutCubic,
      );
      store.setActiveBanner(nextPage);
    });
  }

  void _startCountdown() {
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      ofertaRelampago.atualizarContagem();
    });
  }

  @override
  void dispose() {
    _bannerTimer?.cancel();
    _countdownTimer?.cancel();
    _bannerController.dispose();
    super.dispose();
  }

  String _formatDuration(Duration value) {
    final hours = value.inHours.toString().padLeft(2, '0');
    final minutes = (value.inMinutes % 60).toString().padLeft(2, '0');
    final seconds = (value.inSeconds % 60).toString().padLeft(2, '0');
    return '$hours:$minutes:$seconds';
  }

  String _formatMoney(double value) {
    return 'R\$ ${value.toStringAsFixed(2).replaceAll('.', ',')}';
  }

  void _refreshAll() {
    ofertaRelampago.atualizarProdutos();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEDEDED),
      body: Observer(
        builder: (_) {
          return SafeArea(
            bottom: false,
            child: Stack(
              children: [
                CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(child: _buildHeader(context)),
                    SliverToBoxAdapter(child: _buildHeroCarousel()),
                    SliverToBoxAdapter(child: _buildMembershipBar()),
                    SliverToBoxAdapter(child: _buildShortcutStrip()),
                    SliverPadding(
                      padding: const EdgeInsets.only(bottom: 104),
                      sliver: _buildProductGrid(),
                    ),
                  ],
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: _buildBottomBar(),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final tabs = [
      'Tudo',
      'Moda',
      'Beleza',
      'Celulares',
      'Veiculos',
      'Lar',
      'Computacao',
    ];

    return Container(
      color: const Color(0xFFFFE600),
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 24,
                backgroundColor: Colors.white,
                child: Text(
                  'FP',
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Container(
                  height: 46,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: const [
                      BoxShadow(
                        color: Color.fromRGBO(0, 0, 0, 0.10),
                        blurRadius: 8,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: const TextField(
                    decoration: InputDecoration(
                      hintText: 'Buscar no Mercado Livre',
                      hintStyle: TextStyle(color: Colors.black45, fontSize: 16),
                      prefixIcon: Icon(Icons.search, color: Colors.black45),
                      suffixIcon: Icon(
                        Icons.photo_camera_outlined,
                        color: Colors.black87,
                      ),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Stack(
                clipBehavior: Clip.none,
                children: [
                  const Icon(
                    Icons.notifications_none,
                    size: 31,
                    color: Colors.black87,
                  ),
                  Positioned(
                    right: -3,
                    top: -7,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFF4F6A),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        '2',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 18),
          const Row(
            children: [
              Icon(Icons.location_on_outlined, size: 23, color: Colors.black87),
              SizedBox(width: 8),
              Text(
                'Rua CL-01 00',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black87,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(width: 4),
              Icon(Icons.chevron_right, color: Colors.black87),
            ],
          ),
          const SizedBox(height: 14),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(tabs.length, (index) {
                final selected = index == 0;
                return Padding(
                  padding: const EdgeInsets.only(right: 22),
                  child: Column(
                    children: [
                      Text(
                        tabs[index],
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 17,
                          fontWeight: selected
                              ? FontWeight.w800
                              : FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 8),
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        height: 4,
                        width: selected ? 42 : 0,
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroCarousel() {
    return Container(
      color: const Color(0xFFFFE600),
      padding: const EdgeInsets.fromLTRB(14, 0, 14, 10),
      child: SizedBox(
        height: 164,
        child: PageView.builder(
          controller: _bannerController,
          onPageChanged: store.setActiveBanner,
          itemBuilder: (context, index) {
            final banner = store.banners[index % store.banners.length];
            return _buildHeroBanner(banner);
          },
        ),
      ),
    );
  }

  Widget _buildHeroBanner(BannerItem banner) {
    final gradients = [
      const [Color(0xFF9B00EF), Color(0xFFFF3ADB), Color(0xFFFFD94D)],
      const [Color(0xFF006ADC), Color(0xFF00B8FF), Color(0xFFFFE600)],
      const [Color(0xFF00A650), Color(0xFF45D483), Color(0xFFFFE600)],
    ];
    final gradient = gradients[banner.accentIndex % gradients.length];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: gradient,
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Stack(
          children: [
            Positioned(
              left: 20,
              top: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 3,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF159),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  banner.offerText,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ),
            Positioned(
              left: 22,
              top: 50,
              child: SizedBox(
                width: 170,
                child: Text(
                  banner.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    height: 1,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ),
            Positioned(
              left: 22,
              bottom: 18,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(26),
                ),
                child: Text(
                  banner.subtitle,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    height: 0.92,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ),
            Positioned(
              right: 118,
              bottom: 16,
              child: _buildAppliance(Icons.microwave_outlined, 104, 86),
            ),
            Positioned(
              right: 18,
              bottom: 14,
              child: _buildAppliance(Icons.coffee_maker_outlined, 82, 108),
            ),
            const Positioned(
              right: 148,
              top: 18,
              child: _PriceTag(text: 'R\$579\npor R\$416'),
            ),
            const Positioned(
              right: 24,
              top: 46,
              child: _PriceTag(text: 'DE R\$899\nPOR 467,48'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppliance(IconData icon, double width, double height) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: const Color(0xFF171717),
        borderRadius: BorderRadius.circular(8),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(0, 0, 0, 0.24),
            blurRadius: 12,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Icon(icon, color: Colors.white70, size: width * 0.46),
    );
  }

  Widget _buildMembershipBar() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
      child: Container(
        height: 40,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF5E159F), Color(0xFFC000A3)],
          ),
          borderRadius: BorderRadius.circular(6),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: const Row(
          children: [
            Text(
              'meli+',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w900,
              ),
            ),
            SizedBox(width: 14),
            Expanded(
              child: Text(
                'Viva toda a experiencia Mercado Livre',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Icon(Icons.chevron_right, color: Colors.white),
          ],
        ),
      ),
    );
  }

  Widget _buildShortcutStrip() {
    final shortcuts = [
      (Icons.credit_card, 'GRATIS', 'Pedir Cartao'),
      (Icons.percent, '', 'Ofertas'),
      (Icons.link, 'GANHE \$', 'Afiliados'),
      (Icons.local_movies_outlined, 'GRATIS', 'Mercado Play'),
      (Icons.confirmation_number_outlined, '', 'Cupons'),
      (Icons.directions_car_filled_outlined, 'CRED.', 'Carros'),
    ];

    return Container(
      color: Colors.white,
      height: 118,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        scrollDirection: Axis.horizontal,
        itemCount: shortcuts.length,
        separatorBuilder: (context, index) => const SizedBox(width: 26),
        itemBuilder: (context, index) {
          final item = shortcuts[index];
          return SizedBox(
            width: 78,
            child: Column(
              children: [
                Stack(
                  alignment: Alignment.bottomCenter,
                  clipBehavior: Clip.none,
                  children: [
                    Icon(
                      item.$1,
                      size: 44,
                      color: index.isEven
                          ? Colors.blueGrey.shade700
                          : Colors.amber.shade600,
                    ),
                    if (item.$2.isNotEmpty)
                      Positioned(
                        bottom: -8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF00A650),
                            borderRadius: BorderRadius.circular(9),
                          ),
                          child: Text(
                            item.$2,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  item.$3,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 12, color: Colors.black87),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildProductGrid() {
    final normalProducts = ofertaRelampago.produtosComuns;
    final featured = normalProducts.isEmpty ? null : normalProducts.first;
    final otherProducts = normalProducts.skip(1).toList();

    return SliverGrid(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisExtent: 326,
        crossAxisSpacing: 4,
        mainAxisSpacing: 4,
      ),
      delegate: SliverChildListDelegate([
        _buildFlashPanel(),
        if (featured != null) _buildLargeProductCard(featured),
        ...otherProducts.map(_buildLargeProductCard),
      ]),
    );
  }

  Widget _buildFlashPanel() {
    final products = ofertaRelampago.produtosRelampago;
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFFFE600), Color(0xFFFFF8C8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      padding: const EdgeInsets.fromLTRB(12, 12, 10, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'OFERTAS RELAMPAGO',
            style: TextStyle(
              fontSize: 17,
              fontStyle: FontStyle.italic,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              const Text(
                'Encerram em',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
              ),
              const SizedBox(width: 8),
              _buildTimerPill(
                _formatDuration(ofertaRelampago.durationContagem).replaceAll(
                  ':',
                  ' : ',
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(5),
              ),
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: products.take(3).map(_buildMiniOffer).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimerPill(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(3),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          fontFeatures: [FontFeature.tabularFigures()],
        ),
      ),
    );
  }

  Widget _buildMiniOffer(ItemProduto product) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: _buildProductImage(
              product.imagemProduto,
              width: 66,
              height: 62,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _formatMoney(product.precoOriginalProduto),
                  style: const TextStyle(
                    color: Colors.black54,
                    fontSize: 12,
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  _formatMoney(product.precoFinalProduto),
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 3),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 1,
                  ),
                  color: const Color(0xFFFFE36E),
                  child: Text(
                    '${product.descontoPercentualProduto}% OFF',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLargeProductCard(ItemProduto product) {
    return Container(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              children: [
                Positioned.fill(
                  child: _buildProductImage(
                    product.imagemProduto,
                    width: double.infinity,
                    height: double.infinity,
                  ),
                ),
                Positioned(
                  right: 12,
                  bottom: 12,
                  child: Container(
                    width: 46,
                    height: 46,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Color.fromRGBO(0, 0, 0, 0.14),
                          blurRadius: 8,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.add_shopping_cart_outlined,
                      color: Color(0xFF3483FA),
                    ),
                  ),
                ),
                Positioned(
                  left: 10,
                  bottom: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black54,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.color_lens, size: 13, color: Colors.white),
                        SizedBox(width: 4),
                        Text(
                          '2',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${product.nomeProduto} Em C...',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 16, color: Colors.black87),
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 2,
                      ),
                      color: const Color(0xFF00A650),
                      child: Text(
                        '${product.descontoPercentualProduto}% OFF',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    const SizedBox(width: 7),
                    Text(
                      _formatMoney(product.precoOriginalProduto),
                      style: const TextStyle(
                        color: Colors.black45,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  _formatMoney(product.precoFinalProduto),
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                const Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'Internacional ',
                        style: TextStyle(
                          color: Color(0xFF8B1D3B),
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                      TextSpan(
                        text: 'China ',
                        style: TextStyle(color: Colors.black54),
                      ),
                      TextSpan(
                        text: 'FULL',
                        style: TextStyle(
                          color: Color(0xFF00A650),
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductImage(
    String imageUrl, {
    required double width,
    required double height,
  }) {
    return Image.network(
      imageUrl,
      width: width,
      height: height,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: width,
          height: height,
          color: const Color(0xFFF4F4F4),
          child: const Icon(
            Icons.shopping_bag_outlined,
            size: 54,
            color: Colors.black38,
          ),
        );
      },
    );
  }

  Widget _buildBottomBar() {
    return Container(
      height: 76,
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Color.fromRGBO(0, 0, 0, 0.16),
            blurRadius: 8,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildBottomIcon(Icons.home_outlined, 'Inicio', selected: true),
              _buildBottomIcon(Icons.grid_view_outlined, 'Categorias'),
              const SizedBox(width: 74),
              _buildBottomIcon(Icons.play_circle_outline, 'Videos'),
              _buildBottomIcon(Icons.menu, 'Mais'),
            ],
          ),
          Positioned(
            top: -27,
            left: 0,
            right: 0,
            child: Center(
              child: GestureDetector(
                onTap: _refreshAll,
                child: Container(
                  width: 76,
                  height: 76,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFFE3E3E3),
                      width: 2,
                    ),
                  ),
                  child: const Icon(
                    Icons.shopping_cart_outlined,
                    size: 36,
                    color: Colors.black54,
                  ),
                ),
              ),
            ),
          ),
          const Positioned(
            top: 46,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                'Carrinho',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.black54,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomIcon(
    IconData icon,
    String label, {
    bool selected = false,
  }) {
    final color = selected ? const Color(0xFF3483FA) : Colors.black54;
    return SizedBox(
      width: 70,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 29),
          const SizedBox(height: 3),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12,
              color: color,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _PriceTag extends StatelessWidget {
  const _PriceTag({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(5),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(0, 0, 0, 0.16),
            blurRadius: 8,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 11,
          height: 0.95,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}
