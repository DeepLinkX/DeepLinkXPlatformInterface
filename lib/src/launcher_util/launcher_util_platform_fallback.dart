import 'package:deeplink_x_platform_interface/src/launcher_util/launcher_util_platform.dart';
import 'package:deeplink_x_platform_interface/src/models/android_intent_option.dart';

/// Default launcher until an endorsed implementation registers its handlers.
class LauncherUtilPlatformFallback extends LauncherUtilPlatform {
  @override
  Future<bool> launchUrl(Uri uri) async {
    throw UnimplementedError('launchUrl() not implemented on this platform.');
  }

  @override
  Future<void> launchIntent(AndroidIntentOption options) async {
    throw UnimplementedError('launchIntent() not implemented on this platform.');
  }

  @override
  Future<bool> launchAppByPackageName(String packageName) async {
    throw UnimplementedError('launchAppByPackageName() not implemented on this platform.');
  }

  @override
  Future<bool> launchAppByScheme(String scheme) async {
    throw UnimplementedError('launchAppByScheme() not implemented on this platform.');
  }

  @override
  Future<bool> isAppInstalledByPackageName(String packageName) async {
    throw UnimplementedError('isAppInstalledByPackageName() not implemented on this platform.');
  }

  @override
  Future<bool> isAppInstalledByScheme(String scheme) async {
    throw UnimplementedError('isAppInstalledByScheme() not implemented on this platform.');
  }
}
