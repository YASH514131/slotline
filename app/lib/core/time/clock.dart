/// Testable clock port for deterministic time progression.
abstract interface class Clock {
  DateTime now();
  int nowMilliseconds();
}

/// Standard system wall clock.
final class SystemClock implements Clock {
  const SystemClock();

  @override
  DateTime now() => DateTime.now();

  @override
  int nowMilliseconds() => DateTime.now().millisecondsSinceEpoch;
}
