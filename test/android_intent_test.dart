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

  test('intent values preserve their target, extras and resolved metadata', () {
    const options = AndroidIntentOption(action: 'view', package: 'one');
    expect(options, const AndroidIntentOption(action: 'view', package: 'one'));
    expect(options, isNot(const AndroidIntentOption(action: 'view', package: 'two')));
    const activity = AndroidResolvedActivity(appName: 'Maps', packageName: 'maps', activityName: 'Main');
    expect([activity.appName, activity.packageName, activity.activityName], ['Maps', 'maps', 'Main']);
  });
}
