/*

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../sections/contact_section.dart';
import '../sections/hero_section.dart';
import '../sections/highlights_section.dart';
import '../sections/products_section.dart';
import '../sections/specs_section.dart';

class ActivityHomePage extends StatelessWidget {
  const ActivityHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final nav = Get.find<NavCtrl>();
    final keys = {for (var k in _SectionKey.values) k: GlobalKey()};
    keys.forEach(nav.register);


    return Scaffold(
      //appBar: _TopBar(keys: keys),
      appBar: desktopBody(keys: keys),
      //drawer: Get.width < 600 ? _Drawer(keys: keys) : null,


      //drawer: Drawer(),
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
      floatingActionButton: _FabToTop(keys: keys),
    );
  }
}



class desktopBody extends StatelessWidget implements PreferredSizeWidget
{
  final Map<_SectionKey, GlobalKey?> keys;
  const desktopBody({required this.keys});

  @override
  Widget build(BuildContext context)
  {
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
        _NavButton('Home', () => nav.scrollTo(_SectionKey.home)),
        _NavButton('Highlights', () => nav.scrollTo(_SectionKey.highlights)),
        _NavButton('Products', () => nav.scrollTo(_SectionKey.products)),
        _NavButton('Specs', () => nav.scrollTo(_SectionKey.specs)),
        _NavButton('Contact', () => nav.scrollTo(_SectionKey.contact)),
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
*/
