/// Contest card view model
class ContestCardVM {
  final String id;
  final String title;
  final String emoji;
  final String category;
  final String categoryEmoji;
  final bool isFavorite;

  ContestCardVM({
    required this.id,
    required this.title,
    required this.emoji,
    required this.category,
    required this.categoryEmoji,
    this.isFavorite = false,
  });
}

/// Filter mode for contest recommendations
enum ContestFilterMode { all, favorites }

/// Dashboard state holder
class DashboardState {
  final String? greetingName;
  final double successRate;
  final int recentDocsCount;
  final List<ContestCardVM> recommendedContests;
  final ContestFilterMode filterMode;
  final bool isLoading;
  final bool hasError;
  final String? errorMessage;

  const DashboardState({
    this.greetingName,
    this.successRate = 72.5,
    this.recentDocsCount = 5,
    this.recommendedContests = const [],
    this.filterMode = ContestFilterMode.all,
    this.isLoading = false,
    this.hasError = false,
    this.errorMessage,
  });

  DashboardState copyWith({
    String? greetingName,
    double? successRate,
    int? recentDocsCount,
    List<ContestCardVM>? recommendedContests,
    ContestFilterMode? filterMode,
    bool? isLoading,
    bool? hasError,
    String? errorMessage,
  }) {
    return DashboardState(
      greetingName: greetingName ?? this.greetingName,
      successRate: successRate ?? this.successRate,
      recentDocsCount: recentDocsCount ?? this.recentDocsCount,
      recommendedContests: recommendedContests ?? this.recommendedContests,
      filterMode: filterMode ?? this.filterMode,
      isLoading: isLoading ?? this.isLoading,
      hasError: hasError ?? this.hasError,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
