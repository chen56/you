/// General-purpose console logger for displaying everyday UI/events.
///
/// Following the project's "object method + global var" design principle
/// (instead of `class static` functions), [Log] is a plain class instance and
/// the default instance is exposed as the global variable [log]. Customer code
/// can replace [log] with its own [Log] (or a subclass) instance when a custom
/// sink is needed, i.e. plain dependency injection with no lifecycle to manage.
///
/// ```dart
/// import 'package:you_dart/log.dart';
///
/// void onTap() {
///   log.info('被点中');
/// }
/// ```
class Log {
  /// Creates a logger. [tag] is an optional prefix printed before every message.
  const Log({this.tag});

  /// Optional prefix, printed as `[tag]` before every message.
  final String? tag;

  /// Emits [message] at [level] to the console.
  ///
  /// Override this in a subclass to route logs somewhere other than the
  /// console (e.g. a file or a remote service).
  void sink(String level, String message) {
    final tagPrefix = tag == null ? '' : '[$tag] ';
    // ignore: avoid_print
    print('$tagPrefix[$level] $message');
  }

  /// Print a debug-level event to the console.
  void debug(String message) => sink('DEBUG', message);

  /// Print an info-level event to the console.
  void info(String message) => sink('INFO', message);

  /// Print a warning-level event to the console.
  void warn(String message) => sink('WARN', message);

  /// Print an error-level event to the console.
  void error(String message) => sink('ERROR', message);
}

/// The default [Log] used to display general events to the console.
///
/// Example: `log.info('被点中');`
const Log log = Log();
