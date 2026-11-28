import 'package:get_it/get_it.dart';

import '../../core/logging/app_logger.dart';
import '../../core/time/clock.dart';
import '../config/app_config.dart';

/// Registers core utility singletons into [getIt].
void registerCore(GetIt getIt, AppConfig config) {
  if (!getIt.isRegistered<Clock>()) {
    getIt.registerSingleton<Clock>(const SystemClock());
  }

  if (!getIt.isRegistered<AppLogger>()) {
    getIt.registerSingleton<AppLogger>(
      StandardAppLogger(minLevel: LogLevel.fromString(config.logLevel)),
    );
  }

  if (!getIt.isRegistered<AppConfig>()) {
    getIt.registerSingleton<AppConfig>(config);
  }
}
