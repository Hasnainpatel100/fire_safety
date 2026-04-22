import 'package:flutter/material.dart';

class ProductsSection extends StatelessWidget {
  const ProductsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      _ProductItem(
        title: 'Automatic Fire Detecting & Extinguishing Unit',
        image: 'assets/images1/nasa_automatic_unit.png',

        bullets: const [
          'Independent operation via gravity and temperature—no power needed.',
          'Non-conductive, non-corrosive; horizontal & vertical models.',
          'Ideal for panels, server racks, LPG/CNG compartments, labs.',
          //'Complete discharge providing maximum efficiency.',
        ],
      ),
      _ProductItem(
        title: 'Semi-Automatic Fire Extinguisher',
        image: 'assets/images1/nasa_semi_auto.png', //com

        bullets: const [
          'Leak-proof, reusable until the last drop; 2kg/4kg/6kg clean agent.',
          'Uniform discharge, ergonomic handling, high coverage nozzle.',
          'Non-magnetic variants available for medical equipment.',
        ],
      ),
      _ProductItem(
        title: 'Mini Fire Tenders (Trolley)',
        image: 'assets/images1/nasa_mini_tender.png',
        bullets: const [
          'High-performance mobile units: 10–50kg capacities.',
          'Interlocking leak-proof valves; quick-response for large areas.',
          'Suitable for chemical warehouses and electrical rooms.',
        ],
      ),
      _ProductItem(
        title: 'FK‑5‑1‑12 Trolley',

        image: 'assets/images/nasa_fk5_trolley.png', //completed

        bullets: const [
          'Environmentally friendly agent (0 ODP, ~1 GWP) with heavy-duty build.',
          'Quick-release 4m hose, SS convergent nozzle, wide temp range.',
          'Designed for airports, storage warehouses, and critical facilities.',
        ],
      ),
      _ProductItem(
        title: 'Wet Agent (ACHUK)',

        image: 'assets/images1/nasa_wet_agent.png', //come

        bullets: const [
          'Excellent on Class A fires; controls high temperatures up to ~1100°C.',
          'Long discharge, smoke and re-ignition retardant, SS 304 build.',
          'BIS/IS compliant with eco-friendly profile.',
        ],
      ),
      _ProductItem(
        title: 'Kitchen Fire Extinguisher (Class F)',

        image: 'assets/images1/nasa_kitchen_fire.png', //come

        bullets: const [
          'Ergonomic spray gun for targeted delivery on oil/grease fires.',
          'Long throw to control from safe distance; full SS construction.',
          '25F rating for professional kitchens and hotels.',
        ],
      ),
      _ProductItem(
        title: 'Linear Heat Sensing System',

        image: 'assets/images1/nasa_linear_heat.png',

        bullets: const [
          'Tube acts as detection and delivery; ruptures at heat to discharge.',
          'Available in low/high temperature variants; SS cylinders/valves.',
          'Suited for Class A, B, C and electrical hazards.',
        ],
      ),
      _ProductItem(
        title: 'Non-Magnetic MRI Extinguisher',
        image: 'assets/images1/nasa_non_magnetic.png', //complete

        bullets: const [
          'SS 316 leak-proof valve; uniform pressure until last drop.',
          'Specially designed for MRI environments; non-conductive, non-corrosive.',
          '10-year leak-proof life with user-friendly handling.',
        ],
      ),
    ];


    return _SectionContainer(
      title: 'Featured Products',
      subtitle:
          'Engineered for reliability, safety, and ease of use across diverse fire scenarios.',
      child: LayoutBuilder(
        builder: (context, c) {
          final isWide = c.maxHeight >= 1000;
          final cross = isWide ? 3 : (c.maxWidth >= 680 ? 2 : 1);
          return ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            // gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            //   crossAxisCount: cross,
            //   crossAxisSpacing: 16,
            //   mainAxisSpacing: 16,
            //   childAspectRatio: 3 / 3,
            // ),
            itemBuilder: (context, i) => _ProductCard(item: items[i]),
          );
        },
      ),
    );
  }
}


class _ProductItem {
  final String title;
  final String image;
  final List<String> bullets;

  _ProductItem({
    required this.title,
    required this.image,
    required this.bullets,
  });
}

class _ProductCard extends StatelessWidget {
  final _ProductItem item;

  const _ProductCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      clipBehavior: Clip.antiAlias,
      child: Padding(
       // padding: const EdgeInsets.all(8.0),
        padding: const EdgeInsets.all(32),
        child: Row(
          //crossAxisAlignment: CrossAxisAlignment.stretch,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              flex: 4,
              child: Image.asset(item.image, height: 300, fit: BoxFit.contain),
            ),
            Expanded(
              flex: 7,
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ...item.bullets.map(
                      (b) => Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('•  '),
                            Expanded(child: Text(b)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionContainer extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget child;

  const _SectionContainer({
    required this.title,
    required this.subtitle,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 28),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SelectableText(
                title,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text(subtitle, style: Theme.of(context).textTheme.bodyLarge),
              const SizedBox(height: 16),
              child,
            ],
          ),
        ),
      ),
    );
  }
}
