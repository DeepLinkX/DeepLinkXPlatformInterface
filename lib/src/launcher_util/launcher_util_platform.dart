import 'package:deeplink_x_platform_interface/src/launcher_util/launcher_util_platform_fallback.dart';
import 'package:deeplink_x_platform_interface/src/models/android_intent_option.dart';
import 'package:deeplink_x_platform_interface/src/models/android_resolved_activity.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

/// An abstract class that defines the interface for platform-specific
/// implementations of launcher utilities.
///
/// This class extends [PlatformInterface] and provides methods for launching
/// URLs, intents, and apps, as well as checking for app installations.
///
/// Platform-specific implementations should extend this class and provide
/// concrete implementations for the defined methods.
///
/// The default instance of this interface is set to
/// [LauncherUtilPlatformFallback], which serves as a fallback
/// implementation for platforms that do not support the required features.
abstract class LauncherUtilPlatform extends PlatformInterface {
  /// Creates an instance of [LauncherUtilPlatform].
  ///
  /// This constructor initializes the platform interface with a unique token
  /// to ensure that only subclasses can be instantiated. It is intended to be
  /// used by platform-specific implementations of the launcher utilities.
  LauncherUtilPlatform() : super(token: _token);

  /// Returns the running application's Android ID, or null when unavailable.
  Future<String?> currentApplicationId() async => null;

  static final Object _token = Object();

  static LauncherUtilPlatform _instance = LauncherUtilPlatformFallback();

  /// The default instance of [LauncherUtilPlatform] to use.
  ///
  /// Defaults to [LauncherUtilPlatformFallback].
  static LauncherUtilPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [LauncherUtilPlatform] when
  /// they register themselves.
  static set instance(LauncherUtilPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  /// Attempts to launch the given [uri].
  ///
  /// Returns a [Future] that resolves to a boolean indicating whether the
  /// launch was successful.
  Future<bool> launchUrl(Uri uri);

  /// Opens [uri] only if a native application can handle it without a browser.
  ///
  /// Android implementations must target [packageName]. Other platforms
  /// decline the request unless they support a native-only launch mode.
  Future<bool> launchNativeUrl(Uri uri, {String? packageName}) async => false;

  /// Launches an Android intent (Android-only).
  ///
  /// Implementations without an Android intent handler throw [UnimplementedError].
  Future<void> launchIntent(AndroidIntentOption options);

  /// Android-only launchChooser operation.
  Future<void> launchChooser(AndroidIntentOption options, String title) async =>
      throw UnsupportedError('Android intent operation');

  /// Android-only canResolveActivity operation.
  Future<bool?> canResolveActivity(AndroidIntentOption options) async =>
      throw UnsupportedError('Android intent operation');

  /// Android-only getResolvedActivity operation.
  Future<AndroidResolvedActivity?> getResolvedActivity(AndroidIntentOption options) async =>
      throw UnsupportedError('Android intent operation');

  /// Android-only parseAndLaunch operation.
  Future<void> parseAndLaunch(String uri) async => throw UnsupportedError('Android intent operation');

  /// Android-only sendBroadcast operation.
  Future<void> sendBroadcast(AndroidIntentOption options) async => throw UnsupportedError('Android intent operation');

  /// Android-only sendService operation.
  Future<void> sendService(AndroidIntentOption options) async => throw UnsupportedError('Android intent operation');

  /// Launches an app by its package name.
  ///
  /// Returns a [Future] that resolves to a boolean indicating whether the
  /// operation was successful.
  Future<bool> launchAppByPackageName(String packageName);

  /// Launches an app by its scheme.
  ///
  /// Returns a [Future] that resolves to a boolean indicating whether the
  /// operation was successful.
  Future<bool> launchAppByScheme(String scheme);

  /// Checks if an app is installed by its package name.
  ///
  /// Returns a [Future] that resolves to a boolean indicating whether the
  /// specified app is installed on the device.
  Future<bool> isAppInstalledByPackageName(String packageName);

  /// Checks if an app is installed by its scheme.
  ///
  /// Returns a [Future] that resolves to a boolean indicating whether the
  /// specified app is installed on the device.
  Future<bool> isAppInstalledByScheme(String scheme);
}
