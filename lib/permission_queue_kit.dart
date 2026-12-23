import 'dart:async';

/// Use one queue for every permission prompt in the app.
class PermissionQueue<K extends Object, R> {
  PermissionQueue(this.prompt);
  final Future<R> Function(K) prompt;
  final _pending = <K, Future<R>>{};
  Future<void> _tail = Future.value();

  /// Equal keys share one future until the native prompt completes.
  Future<R> request(K key) {
    final existing = _pending[key];
    if (existing != null) return existing;
    final result = Completer<R>();
    _pending[key] = result.future;
    _tail = _tail.then((_) async {
      try {
        result.complete(await prompt(key));
      } catch (error, stack) {
        result.completeError(error, stack);
      } finally {
        _pending.remove(key);
      }
    });
    return result.future;
  }
}
