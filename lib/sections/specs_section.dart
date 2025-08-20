import 'package:flutter/material.dart';

class SpecsSection extends StatelessWidget {
  const SpecsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return _SectionContainer(
      title: 'Technical Snapshot',
      subtitle: 'Concise specs reflecting brochure highlights.',
      child: Card(
        elevation: 1,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: LayoutBuilder(
            builder: (context, c) {
              final isWide = c.maxWidth > 900;
              return Flex(
                direction: isWide ? Axis.horizontal : Axis.vertical,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _SpecList(
                      title: 'Semi-Automatic (Clean Agent)',
                      items: const [
                        'Capacities: 2kg, 4kg, 6kg',
                        'Fire ratings: up to 2A 55B (model dependent)',
                        'Pressure: 14bar (test 35bar)',
                        'Range: ~2–4m; Discharge: ≥8–13s',
                        'Non-conductive up to ~100kV',
                      ],
                    ),
                  ),
                  const SizedBox(width: 16, height: 16),
                  Expanded(
                    child: _SpecList(
                      title: 'Wet Agent (ACHUK)',
                      items: const [
                        'Class A focus; long discharge time',
                        'Controls high temp fires up to ~1100°C',
                        'SS 304 cylinder/components',
                        'Eco-friendly; re-ignition & smoke retardant',
                      ],
                    ),
                  ),
                  const SizedBox(width: 16, height: 16),
                  Expanded(
                    child: _SpecList(
                      title: 'FK‑5‑1‑12 Trolley',
                      items: const [
                        '0 ODP, ~1 GWP agent',
                        'Quick-release 4m hose; convergent SS nozzle',
                        'Wide operating temperature range',
                        'Designed for large facilities and airports',
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _SpecList extends StatelessWidget {
  final String title;
  final List<String> items;
  const _SpecList({required this.title, required this.items});
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style:
          Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        ...items.map(
              (e) => Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.check_circle,
                  size: 18,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: 8),
                Expanded(child: Text(e)),
              ],
            ),
          ),
        ),
      ],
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
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(fontWeight: FontWeight.w700),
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
