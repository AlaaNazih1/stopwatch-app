import 'dart:async';

import '../../../../core/constants/app_durations.dart';

class StopwatchService {
  StopwatchService({this.tickInterval = AppDurations.timerTick});

  final Duration tickInterval;

  Timer? _timer;
  Duration _elapsed = Duration.zero;
  DateTime? _startedAt;
  bool _isRunning = false;

  bool get isRunning => _isRunning;

  Duration get elapsed {
    if (_isRunning && _startedAt != null) {
      return DateTime.now().difference(_startedAt!);
    }

    return _elapsed;
  }

  void start(void Function() onTick) {
    if (_isRunning) {
      return;
    }

    _startedAt = DateTime.now().subtract(_elapsed);
    _isRunning = true;
    _timer?.cancel();
    _timer = Timer.periodic(tickInterval, (_) {
      _elapsed = elapsed;
      onTick();
    });
  }

  void pause() {
    if (!_isRunning) {
      return;
    }

    _elapsed = elapsed;
    _isRunning = false;
    _startedAt = null;
    _timer?.cancel();
    _timer = null;
  }

  void reset() {
    pause();
    _elapsed = Duration.zero;
  }

  void dispose() {
    _timer?.cancel();
  }
}
