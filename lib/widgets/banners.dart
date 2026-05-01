import 'dart:async';
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

// ─── Dados do carrossel ───────────────────────────────────────────────────────

class _BannerSlide {
  const _BannerSlide({
    required this.imageUrl,
    required this.badge,
    required this.title,
    required this.discount,
  });
  final String imageUrl, badge, title, discount;
}

const _slides = [
  _BannerSlide(
    imageUrl:
        "https://http2.mlstatic.com/D_NQ_NP_612800-MLA52317135870_112022-O.webp",
    badge: "5.5",
    title: "RENOVE A\nSUA CASA",
    discount: "70",
  ),
  _BannerSlide(
    imageUrl:
        "https://http2.mlstatic.com/D_NQ_NP_667425-MLA71086438058_082023-O.webp",
    badge: "NEW",
    title: "MODA\nFEMININA",
    discount: "56",
  ),
  _BannerSlide(
    imageUrl:
        "https://http2.mlstatic.com/D_NQ_NP_833830-MLA52317135870_112022-O.webp",
    badge: "HOT",
    title: "TECH &\nGADGETS",
    discount: "40",
  ),
];

class MainBanner extends StatefulWidget {
  const MainBanner({super.key});

  @override
  State<MainBanner> createState() => _MainBannerState();
}

class _MainBannerState extends State<MainBanner> {
  static const _virtualCount = 99999;
  static const _initialPage = _virtualCount ~/ 2;

  late final PageController _controller;
  late final Timer _timer;
  int _current = 0;

  @override
  void initState() {
    super.initState();
    _controller = PageController(initialPage: _initialPage);
    _timer = Timer.periodic(const Duration(seconds: 3), (_) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      height: 160,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        gradient: const LinearGradient(
          colors: [Color(0xFFB510D3), kPurple],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Stack(
          children: [
            PageView.builder(
              controller: _controller,
              itemCount: _virtualCount,
              onPageChanged: (i) =>
                  setState(() => _current = i % _slides.length),
              itemBuilder: (_, i) =>
                  _BannerPage(slide: _slides[i % _slides.length]),
            ),
            Positioned(
              bottom: 10,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  _slides.length,
                  (i) => AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    width: _current == i ? 16 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: _current == i
                          ? Colors.white
                          : Colors.white.withValues(alpha: 0.4),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BannerPage extends StatelessWidget {
  const _BannerPage({required this.slide});
  final _BannerSlide slide;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: 0,
          left: 0,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            decoration: const BoxDecoration(
              color: kYellow,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(8),
                bottomRight: Radius.circular(12),
              ),
            ),
            child: Text(
              slide.badge,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 32, 16, 28),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      slide.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 22,
                        height: 1.1,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            "ATÉ ",
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            slide.discount,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Text(
                            " %OFF",
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    const Text(
                      "*Confira as condições em mercado-livre.com.br/promocoes",
                      style: TextStyle(color: Colors.white70, fontSize: 6),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Image.network(
                  slide.imageUrl,
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) => const SizedBox(),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class MeliPlusBanner extends StatelessWidget {
  const MeliPlusBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF50007E), Color(0xFF8A19D1)],
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Row(
        children: [
          _MeliPlusBadge(),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              "Viva toda a experiência Mercado Livre",
              style: TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Icon(Icons.arrow_forward_ios, color: Colors.white, size: 14),
        ],
      ),
    );
  }
}

class _MeliPlusBadge extends StatelessWidget {
  const _MeliPlusBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white),
        borderRadius: BorderRadius.circular(4),
      ),
      child: const Text(
        "meli+",
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 10,
        ),
      ),
    );
  }
}
