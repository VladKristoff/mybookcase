import 'book.dart';

/// Доступ к сохранённым книгам. Реализация появится в `data/`.
abstract interface class BookRepository {
  Future<List<Book>> getAll();
  Future<Book?> getById(String id);
  Future<void> save(Book book);
  Future<void> delete(String id);
}
