import 'package:flutter/material.dart';
import '../model/goal.dart';
import '../theme/app-theme.dart';
import '../widgets/day_progress_grid.dart';

/// The "Daily Streak" screen from screenshot 3 — this is the app's
/// landing page. It answers one question for the user in under a second:
/// "what do I need to do today, and how close am I to the next review?"
///
/// Junior-dev note on structure: I take the [Goal] in via constructor
/// (`required this.goal`) rather than reaching for a global singleton or
/// fetching it inside build(). This is dependency injection at its
/// simplest — it makes the widget trivially testable (just pass a fake
/// Goal in a widget test) and keeps this screen ignorant of WHERE the
/// data comes from (sample data today, a database tomorrow).
class HomeScreen extends StatelessWidget {
  final Goal goal;

  const HomeScreen({super.key, required this.goal});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final interval = goal.currentInterval;
    final daysLeft = interval.daysCompleted.length - interval.completedCount;
    // "Active day" = the next unchecked day in this interval.
    final activeDayIndex = interval.daysCompleted.indexWhere((d) => !d);
    final activeDay = activeDayIndex == -1
        ? interval.daysCompleted.length
        : activeDayIndex + 1;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daily Streak'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none_rounded),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.md,
          0,
          AppSpacing.md,
          AppSpacing.xl,
        ),
        children: [
          // Top progress bar — a slim indicator of overall 100-day progress,
          // echoing the thin bar at the very top of screenshot 3.
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.pill),
            child: LinearProgressIndicator(
              value: goal.totalDaysCompleted / 100,
              minHeight: 6,
              backgroundColor: theme.brightness == Brightness.dark
                  ? AppColors.darkSurfaceAlt
                  : Colors.grey.shade200,
              valueColor: const AlwaysStoppedAnimation(AppColors.primaryGreen),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),

          _IntervalHeaderCard(
            intervalNumber: interval.intervalNumber,
            startDay: interval.startDay,
            endDay: interval.endDay,
            daysLeft: daysLeft,
          ),
          const SizedBox(height: AppSpacing.lg),

          Text(
            'Review Interval $activeDay',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          IntervalDayRow(
            daysCompleted: interval.daysCompleted,
            activeDay: activeDay,
          ),
          const SizedBox(height: AppSpacing.lg),

          Text(
            "Today's Goals",
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          _TodayGoalCard(goal: goal),
        ],
      ),
    );
  }
}

/// The green "Interval 1: Days 1-10" hero card at the top of the Home screen.
class _IntervalHeaderCard extends StatelessWidget {
  final int intervalNumber;
  final int startDay;
  final int endDay;
  final int daysLeft;

  const _IntervalHeaderCard({
    required this.intervalNumber,
    required this.startDay,
    required this.endDay,
    required this.daysLeft,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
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
              Icon(
                Icons.local_fire_department_rounded,
                color: AppColors.primaryGreen,
                size: 20,
              ),
              const SizedBox(width: AppSpacing.xs),
              Text(
                'Interval $intervalNumber: Days $startDay-$endDay',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: AppColors.primaryGreen,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            daysLeft > 0
                ? '$daysLeft days until your first 10-day review. Keep the momentum going.'
                : 'Interval complete! Time for your 10-day review.',
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurface.withOpacity(0.6),
            ),
          ),
        ],
      ),
    );
  }
}

/// The bottom card showing today's single actionable task, with a
/// checkbox-style "mark complete" affordance.
class _TodayGoalCard extends StatelessWidget {
  final Goal goal;

  const _TodayGoalCard({required this.goal});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: theme.cardTheme.color,
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.primaryGreen,
              borderRadius: BorderRadius.circular(AppRadius.chip),
            ),
            child: const Icon(Icons.check_rounded, color: Colors.white),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  goal.title,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  goal.subtitle,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurface.withOpacity(0.6),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
