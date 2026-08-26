/// One of the ten 10-day "sprints" that make up a 100-day journey.
///
/// Junior-dev note: we model the interval explicitly instead of just doing
/// `dayNumber ~/ 10` math scattered through the UI. Naming the concept
/// (Interval) makes the code read like the product spec, and gives us one
/// place to add interval-specific data later (e.g. a review note, a badge).
class GoalInterval {
  final int intervalNumber; // 1-10
  final List<bool> daysCompleted; // length 10, one bool per day in this sprint

  const GoalInterval({
    required this.intervalNumber,
    required this.daysCompleted,
  });

  int get startDay => (intervalNumber - 1) * 10 + 1;
  int get endDay => intervalNumber * 10;
  int get completedCount => daysCompleted.where((d) => d).length;
  bool get isComplete => completedCount == daysCompleted.length;
}

/// The single, user-defined goal being tracked across the 100-day journey.
///
/// "Singularity" from the brief: there is exactly one active [Goal] at a
/// time, so this model is intentionally NOT a list. If the app grows a
/// "goal history" feature later, that's a separate list of these.
class Goal {
  final String title;
  final String subtitle;
  final String category; // "Health" | "Learning" | "Habits" (matches brief)
  final int currentStreak;
  final int streaksRecorded;
  final List<GoalInterval> intervals; // always 10 for a 100-day goal

  const Goal({
    required this.title,
    required this.subtitle,
    required this.category,
    required this.currentStreak,
    required this.streaksRecorded,
    required this.intervals,
  });

  int get totalDaysCompleted =>
      intervals.fold(0, (sum, i) => sum + i.completedCount);

  int get currentIntervalIndex {
    // First interval that isn't fully complete is the "active" one.
    final idx = intervals.indexWhere((i) => !i.isComplete);
    return idx == -1 ? intervals.length - 1 : idx;
  }

  GoalInterval get currentInterval => intervals[currentIntervalIndex];

  /// Demo/sample data so every screen renders meaningfully out of the box.
  /// Replace this with a real repository (local DB, API, etc.) later —
  /// see the README section on wiring up persistence.
  factory Goal.sample() {
    List<bool> filled(int count, int total) =>
        List.generate(total, (i) => i < count);

    return Goal(
      title: 'Read for 10 minutes',
      subtitle: 'Focus on your current book and expand your mind.',
      category: 'Learning',
      currentStreak: 14,
      streaksRecorded: 5,
      intervals: [
        GoalInterval(intervalNumber: 1, daysCompleted: filled(10, 10)),
        GoalInterval(intervalNumber: 2, daysCompleted: filled(4, 10)),
        for (int n = 3; n <= 10; n++)
          GoalInterval(intervalNumber: n, daysCompleted: filled(0, 10)),
      ],
    );
  }
}

/// A single friend row for the leaderboard on the Profile screen.
class LeaderboardEntry {
  final String name;
  final double progress; // 0.0–1.0
  final bool isCurrentUser;

  const LeaderboardEntry({
    required this.name,
    required this.progress,
    this.isCurrentUser = false,
  });

  static List<LeaderboardEntry> sample() => const [
    LeaderboardEntry(name: 'Sarah J.', progress: 0.75),
    LeaderboardEntry(name: 'You', progress: 0.60, isCurrentUser: true),
    LeaderboardEntry(name: 'Mike T.', progress: 0.33),
  ];
}

/// A category rollup for the Stats screen's "Category Breakdown" list.
class CategoryStat {
  final String label;
  final int completed;
  final int total;
  final String colorToken; // 'health' | 'learning' | 'habits'

  const CategoryStat({
    required this.label,
    required this.completed,
    required this.total,
    required this.colorToken,
  });

  double get progress => total == 0 ? 0 : completed / total;

  static List<CategoryStat> sample() => const [
    CategoryStat(
      label: 'Health',
      completed: 45,
      total: 100,
      colorToken: 'health',
    ),
    CategoryStat(
      label: 'Learning',
      completed: 28,
      total: 100,
      colorToken: 'learning',
    ),
    CategoryStat(
      label: 'Habits',
      completed: 12,
      total: 100,
      colorToken: 'habits',
    ),
  ];
}
