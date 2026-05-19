import '../../../../core/utils/time_formatter.dart';

class StopwatchViewState {
  const StopwatchViewState({
    required this.elapsed,
    required this.isRunning,
  });

  const StopwatchViewState.initial()
    : elapsed = Duration.zero,
      isRunning = false;

  final Duration elapsed;
  final bool isRunning;

  bool get canReset => elapsed > Duration.zero || isRunning;

  String get formattedElapsed => TimeFormatter.format(elapsed);

  StopwatchViewState copyWith({
    Duration? elapsed,
    bool? isRunning,
  }) {
    return StopwatchViewState(
      elapsed: elapsed ?? this.elapsed,
      isRunning: isRunning ?? this.isRunning,
    );
  }
}
