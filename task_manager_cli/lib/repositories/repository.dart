abstract class Repository<T> {
  Future<List<T>> getAll();

  Future<void> add(T item);

  Future<void> update(List<T> items);

  Future<void> delete(int id);
}