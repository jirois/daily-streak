import 'package:flutter/material.dart';
import '../model/goal.dart';
import '../theme/app_theme.dart';

/// Small metric card — "Current Streak: 14 days", "Total Habits: 128".
/// Seen on both the Stats screen (top row) and the Profile screen.
///
/// Junior-dev note: this is a good example of building ONE flexible widget
/// instead of two near-identical ones ("StreakCard" and "HabitsCard"). The
/// only things that differ between usages are the label, value, and accent
/// color — so those become parameters, not separate classes. Rule of thumb:
/// if you're about to copy-paste a widget and change three strings, stop
/// and parameterize instead.
class MetricCard extends StatelessWidget {
  final String label;
  final String value;
  final Color accentColor;
  final IconData? icon;

  const MetricCard({
    super.key,
    required this.label,
    required this.value,
    required this.accentColor,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: theme.cardTheme.color,
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border(left: BorderSide(color: accentColor, width: 4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  value,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: accentColor,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  label,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurface.withOpacity(0.6),
                  ),
                ),
              ],
            ),
          ),
          if (icon != null)
            Icon(icon, color: accentColor.withOpacity(0.3), size: 28),
        ],
      ),
    );
  }
}

/// One row in the "Category Breakdown" list — label, fraction, and a
/// horizontal progress bar tinted per-category.
class CategoryProgressRow extends StatelessWidget {
  final CategoryStat stat;

  const CategoryProgressRow({super.key, required this.stat});

  Color _colorFor(String token, BuildContext context) {
    switch (token) {
      case 'health':
        return AppColors.health;
      case 'learning':
        return AppColors.learning;
      case 'habits':
        return AppColors.habits;
      default:
        return Theme.of(context).colorScheme.primary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = _colorFor(stat.colorToken, context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: theme.cardTheme.color,
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              ),
              const SizedBox(width: AppSpacing.sm),
              Text(
                stat.label,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              Text(
                '${stat.completed}',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: color,
                ),
              ),
              Text(
                ' / ${stat.total}',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurface.withOpacity(0.5),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.pill),
            child: LinearProgressIndicator(
              value: stat.progress,
              minHeight: 8,
              backgroundColor: isDark
                  ? AppColors.darkSurfaceAlt
                  : Colors.grey.shade200,
              valueColor: AlwaysStoppedAnimation(color),
            ),
          ),
        ],
      ),
    );
  }
}
