import 'package:equatable/equatable.dart';

/// Sealed failure base class.
///
/// Contains a stable, loggable [code] that never contains secret keys or user data.
sealed class Failure extends Equatable {
  const Failure(this.code);

  /// Stable alphanumeric failure code for diagnostics and metrics.
  final String code;

  @override
  List<Object?> get props => <Object?>[code];
}

/// Network connectivity, HTTP, or WebSocket failure.
final class NetworkFailure extends Failure {
  const NetworkFailure(super.code);
}

/// Solana blockchain RPC error or transaction failure.
final class ChainFailure extends Failure {
  const ChainFailure(super.code);
}

/// Cryptographic verification or key derivation failure.
final class CryptoFailure extends Failure {
  const CryptoFailure(super.code);
}

/// Wire protocol decoding or message structure failure.
final class ProtocolFailure extends Failure {
  const ProtocolFailure(super.code);
}

/// Audio device, codec, or jitter buffer failure.
final class AudioFailure extends Failure {
  const AudioFailure(super.code);
}

/// OS permissions denied (Microphone, Camera, Foreground Service).
final class PermissionFailure extends Failure {
  const PermissionFailure(super.code);
}

/// Insufficient wallet balance for transaction fees.
final class InsufficientFunds extends Failure {
  const InsufficientFunds(super.code);
}

/// Configuration or bootstrap failure.
final class ConfigFailure extends Failure {
  const ConfigFailure(super.code);
}

/// Local input validation failure.
final class ValidationFailure extends Failure {
  const ValidationFailure(super.code);
}

/// Secure or local device storage failure.
final class StorageFailure extends Failure {
  const StorageFailure(super.code);
}
