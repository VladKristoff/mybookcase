class Book {
  const Book({
    required this.id,
    required this.title,
    required this.updatedAt,
    this.authors = const [],
    this.isbn,
    this.pageCount,
    this.coverUrl,
    this.deletedAt,
  });

  /// UUID.
  final String id;
  final String title;
  final List<String> authors;
  final String? isbn;
  final int? pageCount;
  final Uri? coverUrl;
  final DateTime updatedAt;

  /// Пометка об удалении, нужна для будущей синхронизации.
  final DateTime? deletedAt;
}
