import 'package:flutter/material.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.sizeOf(context).height * 0.7;
    return Stack(
      children: [
        SizedBox(
          height: h,
          width: double.infinity,
          child: ColorFiltered(
            colorFilter: ColorFilter.mode(
              Colors.black.withOpacity(0.40),
              BlendMode.darken,
            ),
            child: Image.asset(
              'assets/images/fire_image_main.png',
              fit: BoxFit.cover,
            ),
          ),
        ),
        SizedBox(
          height: h,
          width: double.infinity,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1100),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SelectableText(
                      'Automatic Detection. Clean Agents. 24×7 Protection.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 16),
                    SelectableText(
                      'Intelligent, power-free fire protection for critical spaces: panels, server racks, warehouses, kitchens, and more.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(color: Colors.white70),
                    ),
                    const SizedBox(height: 24),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      alignment: WrapAlignment.center,
                      children: const [
                        _Chip(text: 'Clean Agent'),
                        _Chip(text: 'Non-corrosive'),
                        _Chip(text: 'Electrical-safe'),
                        _Chip(text: 'Automatic & Semi-automatic'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _Chip extends StatelessWidget {
  final String text;
  const _Chip({required this.text});
  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(text),
      backgroundColor: Theme.of(context)
          .colorScheme
          .surfaceContainerHighest
          .withOpacity(0.9),
      side: BorderSide(
        color: Theme.of(context).colorScheme.primary.withOpacity(0.5),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    );
  }
}
