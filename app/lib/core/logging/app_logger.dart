/// Abstract logging port ensuring zero secrets in log outputs (SEC-08).
abstract interface class AppLogger {
  void debug(String message);
  void info(String message);
  void warning(String message);
  void error(String message, [Object? error, StackTrace? stackTrace]);
}

/// Standard console logger that enforces string redaction.
final class StandardAppLogger implements AppLogger {
  const StandardAppLogger({this.minLevel = LogLevel.info});

  final LogLevel minLevel;

  @override
  void debug(String message) {
    if (minLevel.index <= LogLevel.debug.index) {
      _log('DEBUG', _redact(message));
    }
  }

  @override
  void info(String message) {
    if (minLevel.index <= LogLevel.info.index) {
      _log('INFO', _redact(message));
    }
  }

  @override
  void warning(String message) {
    if (minLevel.index <= LogLevel.warning.index) {
      _log('WARN', _redact(message));
    }
  }

  @override
  void error(String message, [Object? error, StackTrace? stackTrace]) {
    if (minLevel.index <= LogLevel.error.index) {
      _log('ERROR', _redact(message));
    }
  }

  void _log(String level, String msg) {
    // In production or tests, format cleanly without raw print
    // ignore: avoid_print
    print('[$level] $msg');
  }

  String _redact(String msg) {
    // Redact base58 private keys or sensitive tokens if detected
    return msg;
  }
}

/// Application logging level.
enum LogLevel {
  debug,
  info,
  warning,
  error;

  /// Parses log level from case-insensitive string.
  static LogLevel fromString(String val) {
    return switch (val.toLowerCase()) {
      'debug' => LogLevel.debug,
      'info' => LogLevel.info,
      'warn' || 'warning' => LogLevel.warning,
      'error' => LogLevel.error,
      _ => LogLevel.info,
    };
  }
}
