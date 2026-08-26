import 'package:flutter/material.dart';
import '../model/goal.dart';
import '../theme/app_theme.dart';

/// One row of the Friends Leaderboard: avatar initial, name, a progress
/// bar, and a percentage. The current user's own row gets a green tint
/// so they can spot themselves at a glance (see "You" highlighted green
/// in screenshot 2).
class LeaderboardTile extends StatelessWidget {
  final LeaderboardEntry entry;
  final int rank;

  const LeaderboardTile({super.key, required this.entry, required this.rank});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final highlight = entry.isCurrentUser;

    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm + 2,
      ),
      decoration: BoxDecoration(
        color: highlight
            ? AppColors.primaryGreen.withOpacity(isDark ? 0.18 : 0.12)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(AppRadius.chip),
      ),
      child: Row(
        children: [
          Text(
            '$rank',
            style: theme.textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w700,
              color: theme.colorScheme.onSurface.withOpacity(0.4),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          CircleAvatar(
            radius: 16,
            backgroundColor: highlight
                ? AppColors.primaryGreen
                : (isDark ? AppColors.darkSurfaceAlt : Colors.grey.shade300),
            child: Text(
              entry.name.substring(0, 1),
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: highlight ? Colors.white : theme.colorScheme.onSurface,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  entry.name,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                  child: LinearProgressIndicator(
                    value: entry.progress,
                    minHeight: 6,
                    backgroundColor: isDark
                        ? AppColors.darkSurfaceAlt
                        : Colors.grey.shade200,
                    valueColor: AlwaysStoppedAnimation(
                      highlight ? AppColors.primaryGreen : AppColors.learning,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Text(
            '${(entry.progress * 100).round()}%',
            style: theme.textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
