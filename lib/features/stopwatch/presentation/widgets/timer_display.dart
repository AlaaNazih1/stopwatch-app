import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_durations.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/utils/responsive_utils.dart';

class TimerDisplay extends StatelessWidget {
  const TimerDisplay({
    super.key,
    required this.formattedTime,
    required this.isRunning,
  });

  final String formattedTime;
  final bool isRunning;

  @override
  Widget build(BuildContext context) {
    final textSize = context.responsiveValue(
      min: 26,
      max: 44,
      fraction: 0.1,
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedContainer(
          duration: AppDurations.short,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.medium,
            vertical: AppSpacing.xSmall,
          ),
          decoration: BoxDecoration(
            color: isRunning
                ? AppColors.start.withValues(alpha: 0.14)
                : AppColors.textSecondary.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(999),
          ),
          child: Text(
            isRunning ? 'RUNNING' : 'READY',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.2,
              color: isRunning ? AppColors.start : AppColors.textSecondary,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.large),
        Text(
          formattedTime,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: textSize,
            fontWeight: FontWeight.w800,
            height: 1.1,
            color: AppColors.textPrimary,
            letterSpacing: 1.1,
          ),
        ),
        const SizedBox(height: AppSpacing.small),
        const Text(
          'HH : MM : SS : MS',
          style: TextStyle(
            fontSize: 13,
            color: AppColors.textSecondary,
            letterSpacing: 2,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
