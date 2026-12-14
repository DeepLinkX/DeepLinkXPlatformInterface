import 'package:deeplink_x_platform_interface/deeplink_x_platform_interface.dart';
import 'package:flutter/widgets.dart';

/// Resolves a map request using the registered Android implementation.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  const request = AndroidIntentOption(
    action: 'android.intent.action.VIEW',
    package: 'com.google.android.apps.maps',
    data: 'geo:52.5163,13.3777',
  );
  final launcher = LauncherUtilPlatform.instance;
  if (await launcher.canResolveActivity(request) ?? false) {
    await launcher.launchIntent(request);
  }
}
