import 'package:deeplink_x_platform_interface/deeplink_x_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Android-only operations signal unsupported platforms', () async {
    final fallback = LauncherUtilPlatformFallback();
    const options = AndroidIntentOption(action: 'action_view');
    for (final call in <Future<Object?> Function()>[
      () => fallback.launchChooser(options, 'Open with'),
      () => fallback.canResolveActivity(options),
      () => fallback.getResolvedActivity(options),
      () => fallback.parseAndLaunch('intent://example'),
      () => fallback.sendBroadcast(options),
      () => fallback.sendService(options),
    ]) {
      await expectLater(call(), throwsUnsupportedError);
    }
  });

  test('intent equality compares nested extras and flags by value', () {
    AndroidIntentOption request(String label) => AndroidIntentOption(
      action: 'android.intent.action.VIEW',
      flags: const [1, 2],
      arguments: {
        'label': label,
        'metadata': const {'count': 3},
      },
      arrayArguments: const {
        'ids': [1, 2],
      },
    );

    final first = request('map');
    final second = request('map');
    expect(first, second);
    expect(first.hashCode, second.hashCode);
    expect(first, isNot(request('place')));
    expect(first.toString(), contains('AndroidIntentOption'));
  });

  test('intent values preserve their target, extras and resolved metadata', () {
    const options = AndroidIntentOption(action: 'view', package: 'one');
    expect(options, const AndroidIntentOption(action: 'view', package: 'one'));
    expect(options, isNot(const AndroidIntentOption(action: 'view', package: 'two')));
    AndroidResolvedActivity resolved(String packageName) =>
        AndroidResolvedActivity(appName: 'Maps', packageName: packageName, activityName: 'Main');
    final activity = resolved('maps');
    expect([activity.appName, activity.packageName, activity.activityName], ['Maps', 'maps', 'Main']);
  });
}
