import 'package:get_it/get_it.dart';
import 'package:slotline_audio/slotline_audio.dart';
import 'package:slotline_solana/slotline_solana.dart';

import '../../core/storage/secure_storage.dart';
import '../../core/time/clock.dart';
import '../../features/broadcast/data/slotline_broadcast_engine.dart';
import '../../features/broadcast/domain/ports/broadcast_engine.dart';
import '../../features/broadcast/presentation/cubit/broadcast_cubit.dart';
import '../../features/call/data/incoming_calls_impl.dart';
import '../../features/call/data/slotline_call_engine.dart';
import '../../features/call/domain/ports/call_engine.dart';
import '../../features/call/domain/ports/incoming_calls.dart';
import '../../features/call/presentation/bloc/call_bloc.dart';
import '../../features/contacts/data/repositories/contacts_repository_impl.dart';
import '../../features/contacts/domain/repositories/contacts_repository.dart';
import '../../features/contacts/presentation/cubit/contacts_cubit.dart';
import '../../features/settings/data/repositories/settings_repository_impl.dart';
import '../../features/settings/domain/repositories/settings_repository.dart';
import '../../features/settings/presentation/cubit/settings_cubit.dart';
import '../../features/wallet/data/repositories/wallet_repository_impl.dart';
import '../../features/wallet/domain/repositories/wallet_repository.dart';
import '../../features/wallet/presentation/cubit/wallet_cubit.dart';
import '../config/app_config.dart';

/// Registers wallet, contacts, and related feature repositories and cubits.
void registerFeatures(GetIt getIt, AppConfig config) {
  if (!getIt.isRegistered<SecureStorage>()) {
    getIt.registerLazySingleton<SecureStorage>(
      () => const FlutterSecureStorageAdapter(),
    );
  }

  if (!getIt.isRegistered<WalletRepository>()) {
    getIt.registerLazySingleton<WalletRepository>(
      () => WalletRepositoryImpl(
        secureStorage: getIt<SecureStorage>(),
        rpcClient: getIt<RpcClient>(),
      ),
    );
  }

  if (!getIt.isRegistered<ContactsRepository>()) {
    getIt.registerLazySingleton<ContactsRepository>(
      () => ContactsRepositoryImpl(
        secureStorage: getIt<SecureStorage>(),
        walletRepository: getIt<WalletRepository>(),
      ),
    );
  }

  if (!getIt.isRegistered<WalletCubit>()) {
    getIt.registerLazySingleton<WalletCubit>(
      () => WalletCubit(walletRepository: getIt<WalletRepository>()),
    );
  }

  if (!getIt.isRegistered<ContactsCubit>()) {
    getIt.registerLazySingleton<ContactsCubit>(
      () => ContactsCubit(contactsRepository: getIt<ContactsRepository>()),
    );
  }

  if (!getIt.isRegistered<CallEngine>()) {
    getIt.registerLazySingleton<CallEngine>(
      () => SlotlineCallEngine(
        audioIo: getIt<AudioIo>(),
        codecFactory: getIt<OpusCodec>,
        transport: getIt<StreamTransport>(),
        clock: getIt<Clock>(),
      ),
    );
  }

  if (!getIt.isRegistered<IncomingCalls>()) {
    getIt.registerLazySingleton<IncomingCalls>(
      () => IncomingCallsImpl(transport: getIt<StreamTransport>()),
    );
  }

  if (!getIt.isRegistered<CallBloc>()) {
    getIt.registerLazySingleton<CallBloc>(
      () => CallBloc(
        callEngine: getIt<CallEngine>(),
        incomingCalls: getIt<IncomingCalls>(),
        walletRepository: getIt<WalletRepository>(),
        contactsRepository: getIt<ContactsRepository>(),
      ),
    );
  }

  if (!getIt.isRegistered<SettingsRepository>()) {
    getIt.registerLazySingleton<SettingsRepository>(
      () => SettingsRepositoryImpl(
        storage: getIt<SecureStorage>(),
        config: config,
      ),
    );
  }

  if (!getIt.isRegistered<SettingsCubit>()) {
    getIt.registerLazySingleton<SettingsCubit>(
      () => SettingsCubit(settingsRepository: getIt<SettingsRepository>()),
    );
  }

  if (!getIt.isRegistered<BroadcastEngine>()) {
    getIt.registerLazySingleton<BroadcastEngine>(
      () => SlotlineBroadcastEngine(
        audioIo: getIt<AudioIo>(),
        codecFactory: getIt<OpusCodec>,
        transport: getIt<StreamTransport>(),
        clock: getIt<Clock>(),
      ),
    );
  }

  if (!getIt.isRegistered<BroadcastCubit>()) {
    getIt.registerLazySingleton<BroadcastCubit>(
      () => BroadcastCubit(
        engine: getIt<BroadcastEngine>(),
        walletRepository: getIt<WalletRepository>(),
        secureStorage: getIt<SecureStorage>(),
      ),
    );
  }
}
