import 'dart:async';

import 'package:get_it/get_it.dart';
import 'package:slotline_solana/slotline_solana.dart';

import '../../features/call/data/dynamic_solana_stream_transport.dart';
import '../../features/wallet/domain/repositories/wallet_repository.dart';
import '../../features/wallet/presentation/cubit/wallet_cubit.dart';
import '../config/app_config.dart';

/// Registers Solana RPC client and transport adapters into [getIt].
void registerChain(GetIt getIt, AppConfig config) {
  if (!getIt.isRegistered<RpcClient>()) {
    getIt.registerLazySingleton<RpcClient>(
      () => RpcClient(rpcUri: Uri.parse(config.rpcUrl)),
    );
  }

  if (!getIt.isRegistered<SubscriptionManager>()) {
    getIt.registerLazySingleton<SubscriptionManager>(() {
      final manager = SubscriptionManager(
        wsUri: Uri.parse(config.wsUrl),
        rpcClient: getIt<RpcClient>(),
        commitment: config.commitment,
      );
      unawaited(manager.connect());
      return manager;
    });
  }

  if (!getIt.isRegistered<StreamTransport>()) {
    getIt.registerLazySingleton<StreamTransport>(
      () => DynamicSolanaStreamTransport(
        rpcClient: getIt<RpcClient>(),
        subscriptionManager: getIt<SubscriptionManager>(),
        relayProgramId: Base58.decode(config.relayProgramId),
        getWalletAccount: () async {
          if (getIt.isRegistered<WalletRepository>()) {
            final repo = getIt<WalletRepository>();
            if (repo.currentAccount != null) {
              return repo.currentAccount;
            }
            final res = await repo.loadOrCreate();
            if (res.isOk) {
              return res.unwrap();
            }
          }
          if (getIt.isRegistered<WalletCubit>()) {
            return getIt<WalletCubit>().state.account;
          }
          return null;
        },
      ),
    );
  }
}
