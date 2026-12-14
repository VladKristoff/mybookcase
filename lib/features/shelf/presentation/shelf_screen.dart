import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/placeholder_view.dart';
import '../../../l10n/app_localizations.dart';

class ShelfScreen extends StatelessWidget {
  const ShelfScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final title = AppLocalizations.of(context).shelfTab;

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: PlaceholderView(icon: Icons.shelves, title: title),
    );
  }
}
