import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'sections/contact_section.dart';
import 'sections/hero_section.dart';
import 'sections/highlights_section.dart';
import 'sections/products_section.dart';
import 'sections/specs_section.dart';

void main() {
  runApp(const FireSafetyApp());
}

class ThemeCtrl extends GetxController {
  final isDark = false.obs;
  void toggle() => isDark.value = !isDark.value;
}

enum _SectionKey { home, highlights, products, specs, contact }

class NavCtrl extends GetxController {
  final sections = <_SectionKey, GlobalKey>{}.obs;

  void register(_SectionKey key, GlobalKey gk) => sections[key] = gk;

  void scrollTo(_SectionKey key) {
    final ctx = sections[key]?.currentContext;
    if (ctx != null && ctx.mounted) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final target = sections[key]?.currentContext;
        if (target != null && target.mounted) {
          Scrollable.ensureVisible(
            target,
            duration: const Duration(milliseconds: 600),
            curve: Curves.easeInOutCubic,
            alignment: 0.05,
          );
        }
      });
    }
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final nav = Get.find<NavCtrl>();
    final keys = {for (var k in _SectionKey.values) k: GlobalKey()};
    keys.forEach(nav.register);

    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: width >= 600 ? DesktopAppBar(keys: keys) : null,
      drawer: width < 600 ? AppDrawer(keys: keys) : null,
      body: SingleChildScrollView(
        child: Column(
          children: [
            HeroSection(key: keys[_SectionKey.home]),
            HighlightsSection(key: keys[_SectionKey.highlights]),
            ProductsSection(key: keys[_SectionKey.products]),
            SpecsSection(key: keys[_SectionKey.specs]),
            ContactSection(key: keys[_SectionKey.contact]),
          ],
        ),
      ),
      floatingActionButton: FabToTop(keys: keys),
    );
  }
}

class DesktopAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Map<_SectionKey, GlobalKey?> keys;
  const DesktopAppBar({required this.keys});

  @override
  Widget build(BuildContext context) {
    final nav = Get.find<NavCtrl>();
    final theme = Get.find<ThemeCtrl>();
    return AppBar(
      titleSpacing: 16,
      title: Row(
        children: [
          const Icon(Icons.local_fire_department, color: Colors.red),
          const SizedBox(width: 8),
          Text(
            'NASA Fire Safety',
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ],
      ),
      actions: [
        NavButton('Home', () => nav.scrollTo(_SectionKey.home)),
        NavButton('Highlights', () => nav.scrollTo(_SectionKey.highlights)),
        NavButton('Products', () => nav.scrollTo(_SectionKey.products)),
        NavButton('Specs', () => nav.scrollTo(_SectionKey.specs)),
        NavButton('Contact', () => nav.scrollTo(_SectionKey.contact)),
        const SizedBox(width: 8),
        IconButton(
          tooltip: 'Toggle theme',
          onPressed: theme.toggle,
          icon: Obx(
                () => Icon(theme.isDark.value ? Icons.dark_mode : Icons.light_mode),
          ),
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class AppDrawer extends StatelessWidget {
  final Map<_SectionKey, GlobalKey?> keys;
  const AppDrawer({required this.keys});

  @override
  Widget build(BuildContext context) {
    final nav = Get.find<NavCtrl>();
    final theme = Get.find<ThemeCtrl>();

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),
            child: Text(
              "My Navigation",
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
          ),
          NavButton('Home', () => nav.scrollTo(_SectionKey.home)),
          NavButton("Highlights", () => nav.scrollTo(_SectionKey.highlights)),
          NavButton("Products", () => nav.scrollTo(_SectionKey.products)),
          NavButton("Specs", () => nav.scrollTo(_SectionKey.specs)),
          NavButton("Contact", () => nav.scrollTo(_SectionKey.contact)),
          const Divider(),
          Obx(
                () => ListTile(
              leading: Icon(
                theme.isDark.value ? Icons.dark_mode : Icons.light_mode,
              ),
              title: const Text("Toggle Theme"),
              onTap: theme.toggle,
            ),
          ),
        ],
      ),
    );
  }
}

class FabToTop extends StatelessWidget {
  final Map<_SectionKey, GlobalKey?> keys;
  const FabToTop({required this.keys});
  @override
  Widget build(BuildContext context) {
    final nav = Get.find<NavCtrl>();
    return FloatingActionButton(
      onPressed: () => nav.scrollTo(_SectionKey.home),
      tooltip: 'Back to top',
      child: const Icon(Icons.arrow_upward),
    );
  }
}

class NavButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const NavButton(this.label, this.onTap);
  @override
  Widget build(BuildContext context) {
    return TextButton(onPressed: onTap, child: Text(label));
  }
}

class FireSafetyApp extends StatelessWidget {
  const FireSafetyApp({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ThemeCtrl());
    Get.put(NavCtrl());

    return Obx(() {
      final theme = Get.find<ThemeCtrl>();
      return GetMaterialApp(
        title: 'NASA Fire Safety',
        debugShowCheckedModeBanner: false,
        themeMode: theme.isDark.value ? ThemeMode.dark : ThemeMode.light,
        theme: ThemeData(
          colorSchemeSeed: const Color(0xFFDA3B3B),
          brightness: Brightness.light,
          useMaterial3: true,
          fontFamily: 'Roboto',
        ),
        darkTheme: ThemeData(
          colorSchemeSeed: const Color(0xFFDA3B3B),
          brightness: Brightness.dark,
          useMaterial3: true,
          fontFamily: 'Roboto',
        ),
        home: const HomePage(),
      );
    });
  }
}
