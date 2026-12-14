import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/placeholder_view.dart';
import '../../../l10n/app_localizations.dart';

class CollectionsScreen extends StatelessWidget {
  const CollectionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final title = AppLocalizations.of(context).collectionsTab;

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: PlaceholderView(icon: Icons.collections_bookmark, title: title),
    );
  }
}
