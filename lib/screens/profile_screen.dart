import 'package:flutter/material.dart';
import '../model/goal.dart';
import '../theme/app-theme.dart';
import '../widgets/leaderboard_tile.dart';
import '../widgets/stat_widgets.dart';

/// The Profile screen from screenshot 2: Polaroid-style avatar, identity,
/// two headline stat cards, and the Friends Leaderboard.
///
/// Junior-dev note on the "Polaroid" effect: rather than reaching for an
/// image-editing package, I fake it with plain widgets — a white
/// Container with heavy bottom padding (the classic Polaroid photo
/// border) plus a slightly rotated washi-tape strip using Transform.rotate.
/// This is a good general instinct: before pulling in a new dependency for
/// a visual effect, ask whether Flutter's existing widgets (Container,
/// Transform, DecoratedBox) can already get you there. Fewer dependencies
/// means fewer version conflicts down the road.
class ProfileScreen extends StatelessWidget {
  final String userName;
  final String joinedDate;
  final Goal goal;
  final int totalHabitsCompleted;
  final List<LeaderboardEntry> leaderboard;

  const ProfileScreen({
    super.key,
    required this.userName,
    required this.joinedDate,
    required this.goal,
    required this.totalHabitsCompleted,
    required this.leaderboard,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('User Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.md,
          AppSpacing.md,
          AppSpacing.md,
          AppSpacing.xl,
        ),
        children: [
          Center(child: _PolaroidAvatar(userName: userName)),
          const SizedBox(height: AppSpacing.md),
          Center(
            child: Text(
              userName,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          Center(
            child: Text(
              'Joined $joinedDate',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurface.withOpacity(0.5),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Center(child: _ProfileActionRow()),
          const SizedBox(height: AppSpacing.lg),

          Row(
            children: [
              Expanded(
                child: MetricCard(
                  label: 'Current Streak',
                  value: '${goal.currentStreak} days',
                  accentColor: AppColors.primaryGreen,
                  icon: Icons.local_fire_department_rounded,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: MetricCard(
                  label: 'Total Habits',
                  value: '$totalHabitsCompleted completed',
                  accentColor: AppColors.habits,
                  icon: Icons.emoji_events_rounded,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),

          Text(
            'Friends Leaderboard',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Container(
            padding: const EdgeInsets.all(AppSpacing.sm),
            decoration: BoxDecoration(
              color: theme.cardTheme.color,
              borderRadius: BorderRadius.circular(AppRadius.card),
            ),
            child: Column(
              children: [
                for (int i = 0; i < leaderboard.length; i++)
                  LeaderboardTile(entry: leaderboard[i], rank: i + 1),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PolaroidAvatar extends StatelessWidget {
  final String userName;

  const _PolaroidAvatar({required this.userName});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.topCenter,
      children: [
        Container(
          width: 120,
          padding: const EdgeInsets.fromLTRB(8, 8, 8, 20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(6),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.25),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: AspectRatio(
            aspectRatio: 1,
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.primaryGreen.withOpacity(0.15),
              ),
              alignment: Alignment.center,
              child: Text(
                userName.isNotEmpty ? userName.substring(0, 1) : '?',
                style: const TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.w800,
                  color: AppColors.primaryGreenDark,
                ),
              ),
            ),
          ),
        ),
        // Washi tape strip pinning the polaroid down.
        Positioned(
          top: -10,
          child: Transform.rotate(
            angle: -0.15,
            child: Container(
              width: 60,
              height: 22,
              color: AppColors.tapeYellow.withOpacity(0.85),
            ),
          ),
        ),
      ],
    );
  }
}

class _ProfileActionRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final actions = [
      Icons.edit_outlined,
      Icons.share_outlined,
      Icons.qr_code_rounded,
    ];

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final icon in actions)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: CircleAvatar(
              radius: 18,
              backgroundColor: isDark
                  ? AppColors.darkSurfaceAlt
                  : Colors.grey.shade100,
              child: Icon(
                icon,
                size: 16,
                color: theme.colorScheme.onSurface.withOpacity(0.7),
              ),
            ),
          ),
      ],
    );
  }
}
