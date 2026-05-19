import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/utils/responsive_utils.dart';
import '../../../../shared/widgets/app_action_button.dart';
import '../controllers/stopwatch_controller.dart';
import '../widgets/running_glow_card.dart';
import '../widgets/timer_display.dart';

class StopwatchScreen extends StatefulWidget {
  const StopwatchScreen({super.key});

  @override
  State<StopwatchScreen> createState() => _StopwatchScreenState();
}

class _StopwatchScreenState extends State<StopwatchScreen> {
  late final StopwatchController _controller;

  @override
  void initState() {
    super.initState();
    _controller = StopwatchController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = context.responsiveValue(
      min: AppSpacing.large,
      max: 36,
      fraction: 0.08,
    );

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final state = _controller.state;

        return Scaffold(
          appBar: AppBar(title: const Text('Stopwatch')),
          body: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: Column(
                children: [
                  const Spacer(),
                  RunningGlowCard(
                    isRunning: state.isRunning,
                    child: TimerDisplay(
                      formattedTime: state.formattedElapsed,
                      isRunning: state.isRunning,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xxLarge),
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: AppSpacing.medium,
                    runSpacing: AppSpacing.medium,
                    children: [
                      AppActionButton(
                        label: state.isRunning ? 'Running' : 'Start',
                        icon: state.isRunning
                            ? Icons.play_circle_filled_rounded
                            : Icons.play_arrow_rounded,
                        color: AppColors.start,
                        onPressed: state.isRunning ? null : _controller.start,
                      ),
                      AppActionButton(
                        label: 'Stop',
                        icon: Icons.pause_rounded,
                        color: AppColors.stop,
                        onPressed: state.isRunning ? _controller.pause : null,
                      ),
                      AppActionButton(
                        label: 'Reset',
                        icon: Icons.restart_alt_rounded,
                        color: AppColors.reset,
                        foregroundColor: Colors.black87,
                        onPressed: state.canReset ? _controller.reset : null,
                      ),
                    ],
                  ),
                  const Spacer(),
                  Text(
                    state.isRunning
                        ? 'Tracking time in real time'
                        : 'Start whenever you are ready',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  SizedBox(
                    height: context.isCompactHeight
                        ? AppSpacing.large
                        : AppSpacing.xxLarge,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
