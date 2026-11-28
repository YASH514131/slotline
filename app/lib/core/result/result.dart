import '../failure/failure.dart';

/// Functional Result type: [Ok] with a value or [Err] with a typed [Failure].
sealed class Result<T> {
  const Result();

  /// Whether this result represents a success.
  bool get isOk => this is Ok<T>;

  /// Whether this result represents an error.
  bool get isErr => this is Err<T>;

  /// Returns the wrapped value or throws if [isErr].
  T unwrap() {
    return switch (this) {
      Ok<T>(:final T value) => value,
      Err<T>(:final Failure failure) => throw StateError(
        'Called unwrap on Err: ${failure.code}',
      ),
    };
  }
}

/// Successful result containing [value].
final class Ok<T> extends Result<T> {
  const Ok(this.value);

  /// Result value.
  final T value;

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is Ok<T> && other.value == value);

  @override
  int get hashCode => value.hashCode;
}

/// Error result containing [failure].
final class Err<T> extends Result<T> {
  const Err(this.failure);

  /// Typed failure.
  final Failure failure;

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is Err<T> && other.failure == failure);

  @override
  int get hashCode => failure.hashCode;
}
