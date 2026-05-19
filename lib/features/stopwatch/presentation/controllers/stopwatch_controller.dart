import 'package:flutter/foundation.dart';

import '../../data/models/stopwatch_view_state.dart';
import '../../logic/services/stopwatch_service.dart';

class StopwatchController extends ChangeNotifier {
  StopwatchController({StopwatchService? stopwatchService})
    : _stopwatchService = stopwatchService ?? StopwatchService();

  final StopwatchService _stopwatchService;

  StopwatchViewState _state = const StopwatchViewState.initial();

  StopwatchViewState get state => _state;

  void start() {
    _stopwatchService.start(_handleTick);
    _emitState();
  }

  void pause() {
    _stopwatchService.pause();
    _emitState();
  }

  void reset() {
    _stopwatchService.reset();
    _emitState();
  }

  void _handleTick() {
    _emitState();
  }

  void _emitState() {
    _state = _state.copyWith(
      elapsed: _stopwatchService.elapsed,
      isRunning: _stopwatchService.isRunning,
    );
    notifyListeners();
  }

  @override
  void dispose() {
    _stopwatchService.dispose();
    super.dispose();
  }
}
