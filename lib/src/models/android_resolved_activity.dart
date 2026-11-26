/// Metadata returned by Android for the activity that resolves an intent.
class AndroidResolvedActivity {
  /// Creates a snapshot of the visible activity.
  const AndroidResolvedActivity({required this.appName, required this.packageName, required this.activityName});

  /// User-facing application name.
  final String appName;

  /// Android package that owns the activity.
  final String packageName;

  /// Fully qualified activity class.
  final String activityName;
}
