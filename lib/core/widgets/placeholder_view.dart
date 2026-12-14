import 'package:flutter/widget_previews.dart';
import 'package:material_ui/material_ui.dart';

/// Временная заглушка для ещё не сделанных экранов.
class PlaceholderView extends StatelessWidget {
  const PlaceholderView({super.key, required this.icon, required this.title});

  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: .min,
        spacing: 12,
        children: [
          Icon(icon, size: 64),
          Text(title, style: Theme.of(context).textTheme.headlineSmall),
        ],
      ),
    );
  }
}

@Preview(name: 'Заглушка экрана')
Widget placeholderViewPreview() =>
    const PlaceholderView(icon: Icons.shelves, title: 'Стеллаж');
