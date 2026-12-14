import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/placeholder_view.dart';
import '../../../l10n/app_localizations.dart';

class BooksScreen extends StatelessWidget {
  const BooksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final title = AppLocalizations.of(context).booksTab;

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: PlaceholderView(icon: Icons.menu_book, title: title),
    );
  }
}
