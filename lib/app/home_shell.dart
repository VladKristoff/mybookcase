import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';

/// Общая оболочка с нижней навигацией между разделами.
class HomeShell extends StatelessWidget {
  const HomeShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (index) => navigationShell.goBranch(
          index,
          initialLocation: index == navigationShell.currentIndex,
        ),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.shelves),
            label: l10n.shelfTab,
          ),
          NavigationDestination(
            icon: const Icon(Icons.menu_book),
            label: l10n.booksTab,
          ),
          NavigationDestination(
            icon: const Icon(Icons.collections_bookmark),
            label: l10n.collectionsTab,
          ),
        ],
      ),
    );
  }
}
