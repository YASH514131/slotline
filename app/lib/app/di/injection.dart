import 'package:get_it/get_it.dart';

import '../config/app_config.dart';
import 'audio_module.dart';
import 'chain_module.dart';
import 'core_module.dart';
import 'features_module.dart';

final GetIt sl = GetIt.instance;

/// Configures all dependency injection modules for the application.
Future<void> configureDependencies(GetIt getIt, AppConfig config) async {
  registerCore(getIt, config);
  registerChain(getIt, config);
  await registerAudio(getIt, config);
  registerFeatures(getIt, config);
}
