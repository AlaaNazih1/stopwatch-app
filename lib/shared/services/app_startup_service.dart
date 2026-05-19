import '../../core/constants/app_durations.dart';

abstract final class AppStartupService {
  static Future<void> waitForSplash() {
    return Future<void>.delayed(AppDurations.splash);
  }
}
