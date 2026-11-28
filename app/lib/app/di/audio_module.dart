import 'dart:ffi' show DynamicLibrary;
import 'dart:io' as io;

import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:opus_flutter/opus_flutter.dart' as opus_flutter;
import 'package:slotline_audio/slotline_audio.dart';

import '../../features/call/data/hardware_audio_io.dart';
import '../../features/call/data/native_opus_codec.dart';
import '../config/app_config.dart';

/// Registers audio IO port, Opus codec, and jitter buffer factories into [getIt].
Future<void> registerAudio(GetIt getIt, AppConfig config) async {
  if (!getIt.isRegistered<AudioIo>()) {
    getIt.registerLazySingleton<AudioIo>(() {
      if (!kIsWeb && (io.Platform.isAndroid || io.Platform.isIOS)) {
        return HardwareAudioIo();
      }
      return SimulatedAudioIo(mode: SimulatedToneMode.silence);
    });
  }

  if (!getIt.isRegistered<OpusCodec>()) {
    DynamicLibrary? nativeOpusLib;
    if (!kIsWeb && (io.Platform.isAndroid || io.Platform.isIOS)) {
      try {
        final dynamic loaded = await opus_flutter.load();
        if (loaded is DynamicLibrary) {
          nativeOpusLib = loaded;
        }
      } catch (_) {
        // Fall back to pure-Dart reference codec when libopus cannot be loaded.
      }
    }

    if (nativeOpusLib != null) {
      final DynamicLibrary lib = nativeOpusLib;
      getIt.registerFactory<OpusCodec>(() => NativeOpusCodec(lib));
    } else {
      getIt.registerFactory<OpusCodec>(SlotlineOpusCodec.new);
    }
  }

  if (!getIt.isRegistered<AdaptiveJitterBuffer>()) {
    getIt.registerFactory<AdaptiveJitterBuffer>(
      () => AdaptiveJitterBuffer(
        framesPerBatch: AudioConstants.defaultFramesPerBatch,
        initialTargetDepthMs: AudioConstants.jitterBufferInitialTargetMs,
      ),
    );
  }
}
