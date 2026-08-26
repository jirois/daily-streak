import 'package:flutter/material.dart';
import '../model/goal.dart';
import '../theme/app-theme.dart';
import '../widgets/day_progress_grid.dart';
import '../widgets/stat_widgets.dart';

/// The "Your Progress" analytics screen from screenshot 1: a flattened
/// 100-day grid plus a category breakdown.
///
/// Junior-dev note: notice this screen takes BOTH a [Goal] and a
/// `List<CategoryStat>` as constructor params instead of computing the
/// category breakdown internally. Screens should be "dumb" consumers of
/// data, not places where business logic quietly accumulates. If category
/// aggregation logic lives in a widget's build() method, it's untestable
/// without spinning up the widget tree — keep that kind of logic in your
/// model/repository layer instead.
class StatsScreen extends StatelessWidget {
  final Goal goal;
  final List<CategoryStat> categoryStats;

  const StatsScreen({
    super.key,
    required this.goal,
    required this.categoryStats,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Flatten all 10 intervals into one 100-length list for the big grid.
    final allDays = goal.intervals.expand((i) => i.daysCompleted).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Your Progress')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.md,
          0,
          AppSpacing.md,
          AppSpacing.xl,
        ),
        children: [
          Text(
            "Look at how far you've come!",
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface.withOpacity(0.6),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),

          _TrackerCard(goal: goal, allDays: allDays),
          const SizedBox(height: AppSpacing.lg),

          Text(
            'Category Breakdown',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          for (final stat in categoryStats) CategoryProgressRow(stat: stat),
        ],
      ),
    );
  }
}

class _TrackerCard extends StatelessWidget {
  final Goal goal;
  final List<bool> allDays;

  const _TrackerCard({required this.goal, required this.allDays});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: theme.cardTheme.color,
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                '100-Day Goal Tracker',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          Text(
            'Small steps every day, with rewards every 10 days!',
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurface.withOpacity(0.5),
            ),
          ),
          const SizedBox(height: AppSpacing.md),

          // Two headline metrics, side by side.
          Row(
            children: [
              Expanded(
                child: MetricCard(
                  label: 'Current Streak',
                  value: '${goal.currentStreak} Days',
                  accentColor: AppColors.primaryGreen,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: MetricCard(
                  label: 'Streaks Recorded',
                  value: '${goal.streaksRecorded}',
                  accentColor: AppColors.learning,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),

          DayProgressGrid(daysCompleted: allDays),
          const SizedBox(height: AppSpacing.sm),

          Row(
            children: [
              _LegendDot(color: AppColors.primaryGreen, label: 'Completed'),
              const SizedBox(width: AppSpacing.md),
              _LegendDot(
                color: theme.brightness == Brightness.dark
                    ? AppColors.darkSurfaceAlt
                    : Colors.grey.shade300,
                label: 'Pending',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendDot({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
          ),
        ),
      ],
    );
  }
}
