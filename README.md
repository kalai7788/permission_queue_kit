# permission_queue_kit

Serialize permission prompts and coalesce simultaneous requests for the same permission in Flutter apps.

## Install from GitHub

Add this entry to your app’s dependencies in pubspec.yaml and run `flutter pub get`. Pin a reviewed commit instead of main for reproducible builds.

~~~yaml
dependencies:
  permission_queue_kit:
    git:
      url: https://github.com/kalai7788/permission_queue_kit.git
      ref: main
~~~

## Using it with [permission_handler](https://pub.dev/packages/permission_handler)

This is an independent helper. Add the plugin separately and import `package:permission_queue_kit/permission_queue_kit.dart`. The snippet uses app-specific callbacks and assumes the plugin is imported.

~~~dart
final queue = PermissionQueue<Permission, PermissionStatus>(
  (permission) => permission.request(),
);
final status = await queue.request(Permission.camera);
~~~

Share one queue across screens. Request on a user action and check the returned status. Errors reach the original caller while the queue continues. Configure native permission declarations separately.

## Tests

Run `dart pub get` and `dart test` in this repository. See the [test cases](test/permission_queue_kit_test.dart) for executable examples.

[MIT license](LICENSE)
