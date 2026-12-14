/// Как книга стоит на полке.
enum BookPlacement {
  /// Обложкой вперёд.
  faceOut,

  /// Корешком вперёд, вертикально.
  spineOut,

  /// Горизонтально, в стопке.
  stacked,
}

/// Предмет на стеллаже.
sealed class ShelfItem {
  const ShelfItem({
    required this.id,
    required this.shelfIndex,
    required this.xCm,
    required this.updatedAt,
    this.deletedAt,
  });

  /// UUID.
  final String id;

  /// Номер полки сверху, начиная с нуля.
  final int shelfIndex;

  /// Отступ от левого края полки в условных сантиметрах.
  final double xCm;

  final DateTime updatedAt;
  final DateTime? deletedAt;
}

final class ShelfBook extends ShelfItem {
  const ShelfBook({
    required super.id,
    required super.shelfIndex,
    required super.xCm,
    required super.updatedAt,
    super.deletedAt,
    required this.bookId,
    required this.placement,
    this.stackLevel = 0,
  });

  final String bookId;
  final BookPlacement placement;

  /// Место в стопке снизу вверх, для [BookPlacement.stacked].
  final int stackLevel;
}

final class ShelfDecoration extends ShelfItem {
  const ShelfDecoration({
    required super.id,
    required super.shelfIndex,
    required super.xCm,
    required super.updatedAt,
    super.deletedAt,
    required this.assetId,
  });

  final String assetId;
}
