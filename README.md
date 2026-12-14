# deeplink_x_platform_interface

A common platform interface for the `deeplink_x` plugin.

This interface allows platform-specific implementations of the `deeplink_x`
plugin, as well as the plugin itself, to ensure they are supporting the
same interface.

## Usage

To implement a new platform-specific implementation of `deeplink_x`, extend
`LauncherUtilPlatform` with an implementation that performs the
platform-specific behavior, and when you register your plugin, set the default
`LauncherUtilPlatform` by calling
`LauncherUtilPlatform.instance = MyPlatformLauncherUtil()`.

Version 0.1.2 requires Flutter 3.50.0 and Dart 3.14.0. Extend `LauncherUtilPlatform` to inherit the Android-only intent defaults. Applications access launch results and Android intent operations through [deeplink_x](https://pub.dev/packages/deeplink_x).

Add `launchNativeUrl` with a default that declines HTTP and HTTPS links when native-only handling is unavailable.
