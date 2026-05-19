import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_durations.dart';
import '../../../../core/constants/app_spacing.dart';

class RunningGlowCard extends StatefulWidget {
  const RunningGlowCard({
    super.key,
    required this.child,
    required this.isRunning,
  });

  final Widget child;
  final bool isRunning;

  @override
  State<RunningGlowCard> createState() => _RunningGlowCardState();
}

class _RunningGlowCardState extends State<RunningGlowCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: AppDurations.glowPulse,
    );
    _pulseAnimation = Tween<double>(begin: 0.98, end: 1.02).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
    _syncAnimationState();
  }

  @override
  void didUpdateWidget(covariant RunningGlowCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isRunning != widget.isRunning) {
      _syncAnimationState();
    }
  }

  void _syncAnimationState() {
    if (widget.isRunning) {
      _controller.repeat(reverse: true);
    } else {
      _controller
        ..stop()
        ..value = 0.5;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _pulseAnimation,
      builder: (context, child) {
        final animatedScale = widget.isRunning ? _pulseAnimation.value : 1.0;
        final glowOpacity = widget.isRunning ? 0.32 : 0.14;

        return Transform.scale(
          scale: animatedScale,
          child: AnimatedContainer(
            duration: AppDurations.medium,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.xLarge,
              vertical: AppSpacing.xxLarge,
            ),
            decoration: BoxDecoration(
              color: AppColors.surface.withValues(alpha: 0.92),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(
                color: widget.isRunning
                    ? AppColors.primary.withValues(alpha: 0.55)
                    : AppColors.surfaceBorder,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.shadow,
                  blurRadius: 32,
                  offset: const Offset(0, 16),
                ),
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: glowOpacity),
                  blurRadius: widget.isRunning ? 36 : 18,
                  spreadRadius: widget.isRunning ? 4 : 1,
                ),
              ],
            ),
            child: child,
          ),
        );
      },
      child: widget.child,
    );
  }
}
