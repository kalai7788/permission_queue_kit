import 'dart:async';
import 'package:test/test.dart';
import 'package:permission_queue_kit/permission_queue_kit.dart';

void main() {
  test('shares prompts and continues after errors', () async {
    final release = Completer<void>();
    final seen = <String>[];
    final queue = PermissionQueue<String, bool>((key) async {
      seen.add(key);
      if (key == 'camera') {
        await release.future;
        throw StateError('unavailable');
      }
      return true;
    });
    final first = queue.request('camera');
    expect(identical(first, queue.request('camera')), isTrue);
    final next = queue.request('audio');
    await Future<void>.delayed(Duration.zero);
    expect(seen, ['camera']);
    release.complete();
    await expectLater(first, throwsStateError);
    expect(await next, isTrue);
    expect(seen, ['camera', 'audio']);
  });
}
