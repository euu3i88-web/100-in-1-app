import 'package:flutter/material.dart';
import '../data/app_catalog.dart';
import '../widgets/app_card.dart';
import 'mini_app_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.onToggleTheme, required this.isDark});
  final VoidCallback onToggleTheme;
  final bool isDark;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _search = TextEditingController();
  final Set<String> _favorites = {};
  String _category = 'All';
  bool _favoritesOnly = false;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final apps = allMiniApps.where((app) {
      final matchesText = app.name.toLowerCase().contains(_search.text.toLowerCase()) ||
          app.category.toLowerCase().contains(_search.text.toLowerCase());
      final matchesCategory = _category == 'All' || app.category == _category;
      final matchesFavorite = !_favoritesOnly || _favorites.contains(app.name);
      return matchesText && matchesCategory && matchesFavorite;
    }).toList();

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 12, 18, 8),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Container(
                      width: 42, height: 42,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        gradient: const LinearGradient(colors: [Color(0xFF6366F1), Color(0xFF10B981)]),
                      ),
                      child: const Icon(Icons.apps_rounded, color: Colors.white),
                    ),
                    const SizedBox(width: 11),
                    const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('ONEHUB 100', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w900, letterSpacing: 1.1)),
                      Text('Your everyday offline toolkit', style: TextStyle(fontSize: 11, color: Colors.grey)),
                    ])),
                    IconButton(onPressed: widget.onToggleTheme,
                      icon: Icon(widget.isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded)),
                  ]),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight,
                        colors: [Color(0xFF202B4A), Color(0xFF18243A), Color(0xFF12352F)]),
                      border: Border.all(color: const Color(0x556366F1)),
                    ),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      const Text('Everything you need.', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w900, color: Colors.white)),
                      const Text('One app. 100 useful tools. Works offline.', style: TextStyle(color: Colors.white70, fontSize: 12)),
                      const SizedBox(height: 16),
                      Row(children: [
                        _Stat(value: '100', label: 'MINI APPS'),
                        const SizedBox(width: 22),
                        _Stat(value: '10', label: 'CATEGORIES'),
                        const SizedBox(width: 22),
                        _Stat(value: '0', label: 'NETWORK'),
                      ]),
                    ]),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _search,
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      hintText: 'Search all 100 apps...',
                      prefixIcon: const Icon(Icons.search_rounded),
                      suffixIcon: _search.text.isEmpty ? null : IconButton(
                        onPressed: () { _search.clear(); setState(() {}); },
                        icon: const Icon(Icons.close)),
                      filled: true,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                    ),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    height: 38,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _CategoryChip(label: 'All', selected: _category == 'All', onTap: () => setState(() => _category = 'All')),
                        ...allCategories.map((c) => _CategoryChip(
                          label: c, selected: _category == c, color: categoryColor(c),
                          onTap: () => setState(() => _category = c))),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(children: [
                    const Expanded(child: Text('Explore mini-apps', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800))),
                    TextButton.icon(
                      onPressed: () => setState(() => _favoritesOnly = !_favoritesOnly),
                      icon: Icon(_favoritesOnly ? Icons.favorite : Icons.favorite_border, size: 17),
                      label: Text(_favoritesOnly ? 'All apps' : 'Favorites'),
                    ),
                  ]),
                ]),
              ),
            ),
            if (apps.isEmpty)
              const SliverToBoxAdapter(child: Padding(
                padding: EdgeInsets.all(30), child: Center(child: Text('No apps found. Try another search.'))))
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(18, 0, 18, 24),
                sliver: SliverGrid(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final app = apps[index];
                    return AppCard(
                      app: app,
                      isFavorite: _favorites.contains(app.name),
                      onTap: () => Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => MiniAppScreen(app: app))),
                      onFavorite: () => setState(() {
                        if (!_favorites.add(app.name)) _favorites.remove(app.name);
                      }),
                    );
                  }, childCount: apps.length),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: 1.24),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.value, required this.label});
  final String value, label;
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text(value, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900)),
    Text(label, style: const TextStyle(color: Colors.white60, fontSize: 9, letterSpacing: .8)),
  ]);
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({required this.label, required this.selected, required this.onTap, this.color});
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final Color? color;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(right: 7),
    child: ChoiceChip(
      label: Text(label, style: const TextStyle(fontSize: 11)),
      selected: selected,
      onSelected: (_) => onTap(),
      avatar: label == 'All' ? null : Icon(categoryIcon(label), size: 14, color: color),
      selectedColor: const Color(0xFF6366F1).withOpacity(.2),
      side: BorderSide(color: selected ? const Color(0xFF6366F1) : Colors.transparent),
    ),
  );
}
