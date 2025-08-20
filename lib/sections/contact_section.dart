import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    return _SectionContainer(
      title: 'Get In Touch',
      subtitle: 'For product sizing, placement, and quotations.',
      child: Card(
        elevation: 1,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: LayoutBuilder(
            builder: (context, c) {
              final isWide = c.maxWidth > 900;
              return Flex(
                direction: isWide ? Axis.horizontal : Axis.vertical,
                crossAxisAlignment:
                isWide ? CrossAxisAlignment.start : CrossAxisAlignment.center,
                children: [
                  // Left column: details and buttons
                  Expanded(
                    flex: isWide ? 3 : 0,
                    child: Column(
                      crossAxisAlignment:
                      isWide ? CrossAxisAlignment.stretch : CrossAxisAlignment.center,
                      children: [
                        Text(
                          'Lotus Infotech — NASA Fire Technology Limited',
                          textAlign: isWide ? TextAlign.start : TextAlign.center,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          '101, Vinayak Complex, Opp. Sar Corporate Center, Nr. Krishna Petrol Pump, Udhna Main Road, Surat - 395002 (Gujarat)',
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Helpline: 87800 63639  |  Phone: 0261-3513979',
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Mob: 9825595688, 937770300  |  Email: lotusinfotech80@gmail.com',
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        Wrap(
                          spacing: 8,
                          alignment: isWide ? WrapAlignment.start : WrapAlignment.center,
                          children: [
                            FilledButton.icon(
                              onPressed: () =>
                                  Get.snackbar('Contact', 'Opening email client...'),
                              icon: const Icon(Icons.email),
                              label: const Text('Email'),
                            ),
                            OutlinedButton.icon(
                              onPressed: () =>
                                  Get.snackbar('Contact', 'Calling helpline...'),
                              icon: const Icon(Icons.call),
                              label: const Text('Call'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  SizedBox(width: isWide ? 24 : 0, height: isWide ? 0 : 24),

                  // Right: image
                  Expanded(
                    flex: isWide ? 2 : 0,
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: isWide ? 420 : c.maxWidth,
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: AspectRatio(
                          aspectRatio: 16 / 10,
                          child: Image.asset(
                            'assets/images/last_image.png',
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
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
