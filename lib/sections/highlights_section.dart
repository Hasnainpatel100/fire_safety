import 'package:flutter/material.dart';

class HighlightsSection extends StatelessWidget {
  const HighlightsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return _SectionContainer(
      title: 'Why NASA Fire Safety?',
      subtitle:
      'From automatic units that require no power to specialized wet agents for Class A and F fires, the range delivers reliability and clean performance.',
      child: Wrap(
        spacing: 16,
        runSpacing: 16,
        children: const [
          _HighlightCard(
            icon: Icons.auto_mode,
            title: 'Automatic Units',
            text:
            'Gravity and temperature-driven actuation—no power or batteries required; ideal for enclosed critical areas.',
          ),
          _HighlightCard(
            icon: Icons.handyman,
            title: 'Semi-Automatic Design',
            text:
            'Leak-proof valves, uniform pressure, and reusable discharge until the last drop for A, B, C, and electrical fires.',
          ),
          _HighlightCard(
            icon: Icons.cloud_done,
            title: 'Clean Agents',
            text:
            'Electrically non-conductive, non-corrosive FE-36 and FK-5-1-12 options for sensitive equipment.',
          ),
          _HighlightCard(
            icon: Icons.local_fire_department,
            title: 'Wet Agent (ACHUK)',
            text:
            'High rating for solid fires; retards smoke and re-ignition, with long discharge and eco-friendly profile.',
          ),
        ],
      ),
    );
  }
}

class _HighlightCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String text;
  const _HighlightCard({
    required this.icon,
    required this.title,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 520),
      child: Card(
        elevation: 1,
        clipBehavior: Clip.antiAlias,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 26,
                backgroundColor:
                Theme.of(context).colorScheme.primary.withOpacity(0.12),
                child: Icon(
                  icon,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(text),
                  ],
                ),
              ),
            ],
          ),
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
      //padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 28),
      padding: const EdgeInsets.all(32),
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
