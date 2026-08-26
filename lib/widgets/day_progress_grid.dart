import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// The full 10x10 "100-Day Goal Tracker" grid from the Stats screen.
///
/// Junior-dev note: I used a GridView.builder with a fixed itemCount of 100
/// rather than nesting 10 Rows manually. It's less code, it's what
/// GridView is *for*, and — important habit to build now — GridView.builder
/// only builds the cells that are actually laid out, so this stays cheap
/// even if you later bump this to a 365-day tracker.
class DayProgressGrid extends StatelessWidget {
  final List<bool> daysCompleted; // length 100
  final int intervalSize;

  const DayProgressGrid({
    super.key,
    required this.daysCompleted,
    this.intervalSize = 10,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: daysCompleted.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 10,
        crossAxisSpacing: 6,
        mainAxisSpacing: 6,
      ),
      itemBuilder: (context, index) {
        final dayNumber = index + 1;
        final done = daysCompleted[index];
        // Every 10th day is an interval milestone — give it a subtle ring
        // instead of a new color, so it reads as "special" without
        // competing with the green completion signal.
        final isMilestone = dayNumber % intervalSize == 0;

        return _DayDot(done: done, isMilestone: isMilestone);
      },
    );
  }
}

class _DayDot extends StatelessWidget {
  final bool done;
  final bool isMilestone;

  const _DayDot({required this.done, required this.isMilestone});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final emptyColor = isDark ? AppColors.darkSurfaceAlt : Colors.grey.shade200;

    return Container(
      decoration: BoxDecoration(
        color: done ? AppColors.primaryGreen : emptyColor,
        shape: BoxShape.circle,
        border: isMilestone
            ? Border.all(
                color: AppColors.primaryGreen.withOpacity(done ? 0 : 0.6),
                width: 1.5,
              )
            : null,
      ),
      child: done
          ? const Icon(Icons.check_rounded, color: Colors.white, size: 12)
          : null,
    );
  }
}

/// The 10-circle "Review Interval" row from the Daily Streak screen —
/// a zoomed-in view of just the CURRENT interval, with the active day
/// highlighted (see the orange-ringed circle "5" in your third screenshot).
class IntervalDayRow extends StatelessWidget {
  final List<bool> daysCompleted; // length 10
  final int activeDay; // 1-indexed day within this interval

  const IntervalDayRow({
    super.key,
    required this.daysCompleted,
    required this.activeDay,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final emptyColor = isDark ? AppColors.darkSurfaceAlt : Colors.grey.shade200;

    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: List.generate(daysCompleted.length, (i) {
        final dayNumber = i + 1;
        final done = daysCompleted[i];
        final isActive = dayNumber == activeDay;

        return Container(
          width: 32,
          height: 32,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: done ? AppColors.primaryGreen : emptyColor,
            shape: BoxShape.circle,
            border: isActive
                ? Border.all(color: AppColors.habits, width: 2)
                : null,
          ),
          child: done
              ? const Icon(Icons.check_rounded, color: Colors.white, size: 16)
              : Text(
                  '$dayNumber',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.lightTextSecondary,
                  ),
                ),
        );
      }),
    );
  }
}
