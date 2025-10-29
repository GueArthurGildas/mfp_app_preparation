import 'package:flutter/material.dart';
import '../models/models.dart';
import '../models/dashboard_models.dart';
import '../repositories/dashboard_repository.dart';
import '../theme/app_theme.dart';
import '../widgets/dashboard_widgets.dart';
import 'results_screen.dart';

/// Animation type enum
enum AnimationType { fade, slideUp, slideLeft, scale }

class DashboardScreen extends StatefulWidget {
  final DashboardRepository? repository;

  const DashboardScreen({
    super.key,
    this.repository,
  });

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with SingleTickerProviderStateMixin {
  late DashboardRepository _repository;
  late DashboardState _state;
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _repository = widget.repository ?? DashboardRepositoryImpl();
    _state = const DashboardState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    )..forward();

    _loadDashboardData();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  /// Load all dashboard data
  Future<void> _loadDashboardData() async {
    try {
      setState(() => _state = _state.copyWith(isLoading: true, hasError: false));

      final greetingName = await _repository.getGreetingName();
      final successRate = await _repository.getSuccessRate();
      final recentDocsCount = await _repository.getRecentDocsCount();
      final contests = await _repository.getAllContests();

      setState(() {
        _state = _state.copyWith(
          greetingName: greetingName,
          successRate: successRate,
          recentDocsCount: recentDocsCount,
          recommendedContests: contests,
          isLoading: false,
          hasError: false,
        );
      });
    } catch (e) {
      setState(() {
        _state = _state.copyWith(
          hasError: true,
          errorMessage: 'Erreur lors du chargement des données',
          isLoading: false,
        );
      });
    }
  }

  /// Handle filter mode change
  Future<void> _onFilterModeChanged(ContestFilterMode newMode) async {
    setState(() => _state = _state.copyWith(filterMode: newMode));

    try {
      final contests = newMode == ContestFilterMode.all
          ? await _repository.getAllContests()
          : await _repository.getFavoriteContests();

      setState(() {
        _state = _state.copyWith(recommendedContests: contests);
      });
    } catch (e) {
      setState(() {
        _state = _state.copyWith(
          hasError: true,
          errorMessage: 'Erreur lors du filtrage',
        );
      });
    }
  }

  /// Navigate to stats/results screen
  void _navigateToStats() {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            ResultsScreen(userProfile: _buildUserProfile()),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  /// Navigate to documents screen (placeholder)
  void _navigateToDocuments() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Documents - Fonctionnalité à implémenter'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  /// Navigate to contest details (placeholder)
  void _navigateToContestDetails(ContestCardVM contest) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${contest.title} - Détails à implémenter'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  /// Navigate to quick link screens
  void _navigateToQuickLink(String route) {
    String routeName = '';
    String routeLabel = '';

    switch (route) {
      case 'inscription':
        routeName = 'Procédure d\'inscription';
        routeLabel = 'inscription';
        break;
      case 'news':
        routeName = 'Actualités (concours)';
        routeLabel = 'news';
        break;
      case 'tips':
        routeName = 'Conseils et astuces';
        routeLabel = 'tips';
        break;
      case 'results':
        routeName = 'Résultats des concours';
        routeLabel = 'results';
        break;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$routeName - Route: $routeLabel (TODO)'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  /// Build a sample user profile for navigation
  UserProfile _buildUserProfile() {
    return UserProfile(
      name: _state.greetingName ?? 'Candidat',
      attempts: [],
      questions: [],
    );
  }

  /// Get filtered contests based on current filter mode
  List<ContestCardVM> _getFilteredContests() {
    if (_state.filterMode == ContestFilterMode.all) {
      return _state.recommendedContests;
    } else {
      return _state.recommendedContests
          .where((contest) => contest.isFavorite)
          .toList();
    }
  }

  @override
  Widget build(BuildContext context) {
    final filteredContests = _getFilteredContests();
    final isSmallScreen = MediaQuery.of(context).size.width < 600;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _loadDashboardData,
          child: CustomScrollView(
            slivers: [
              // Greeting header with fade animation
              SliverToBoxAdapter(
                child: _buildAnimatedWidget(
                  child: _buildHeader(),
                  delay: const Duration(milliseconds: 100),
                ),
              ),

              // Info cards section - Professional orange card with slide animation
              SliverToBoxAdapter(
                child: _buildAnimatedWidget(
                  child: _buildInfoCardsSection(),
                  delay: const Duration(milliseconds: 200),
                  animationType: AnimationType.slideUp,
                ),
              ),

              // Section header with filter toggle - fade animation
              SliverToBoxAdapter(
                child: _buildAnimatedWidget(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacing16),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Concours Recommandés',
                            style: AppTypography.headlineMedium.copyWith(
                              color: AppColors.textPrimary,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 8),
                        FilterToggle(
                          currentMode: _state.filterMode,
                          onModeChanged: _onFilterModeChanged,
                        ),
                      ],
                    ),
                  ),
                  delay: const Duration(milliseconds: 300),
                ),
              ),

              SliverToBoxAdapter(
                child: SizedBox(height: AppTheme.spacing12),
              ),

              // Contest grid - Horizontal scroll with 2 rows
              if (_state.isLoading)
                SliverFillRemaining(
                  child: Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primaryOrange,
                    ),
                  ),
                )
              else if (_state.hasError && filteredContests.isEmpty)
                SliverFillRemaining(
                  child: EmptyContestState(
                    message: _state.errorMessage ?? 'Erreur lors du chargement',
                    onRetry: _loadDashboardData,
                  ),
                )
              else if (filteredContests.isEmpty)
                  SliverFillRemaining(
                    child: EmptyContestState(
                      message: _state.filterMode == ContestFilterMode.favorites
                          ? 'Aucun concours favori pour l\'instant.'
                          : 'Aucun concours recommandé pour l\'instant.',
                    ),
                  )
                else
                  SliverToBoxAdapter(
                    child: _buildAnimatedWidget(
                      child: _buildHorizontalContestSection(filteredContests),
                      delay: const Duration(milliseconds: 400),
                      animationType: AnimationType.slideLeft,
                    ),
                  ),

              // Quick links section
              SliverToBoxAdapter(
                child: _buildAnimatedWidget(
                  child: Padding(
                    padding: const EdgeInsets.only(top: AppTheme.spacing24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SectionHeader(
                          title: 'Liens rapides',
                        ),
                        Container(
                          margin: const EdgeInsets.symmetric(
                            horizontal: AppTheme.spacing16,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
                            border: Border.all(
                              color: AppColors.grey100,
                            ),
                            boxShadow: AppTheme.shadowSmall,
                          ),
                          child: Column(
                            children: [
                              QuickLinkTile(
                                label: 'Procédure d\'inscription',
                                onTap: () => _navigateToQuickLink('inscription'),
                              ),
                              QuickLinkTile(
                                label: 'Actualités (concours)',
                                onTap: () => _navigateToQuickLink('news'),
                              ),
                              QuickLinkTile(
                                label: 'Conseils et astuces',
                                onTap: () => _navigateToQuickLink('tips'),
                              ),
                              QuickLinkTile(
                                label: 'Résultats des concours',
                                onTap: () => _navigateToQuickLink('results'),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  delay: const Duration(milliseconds: 500),
                  animationType: AnimationType.slideUp,
                ),
              ),

              // Bottom padding
              SliverToBoxAdapter(
                child: SizedBox(
                  height: MediaQuery.of(context).padding.bottom + AppTheme.spacing24,
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildCustomBottomNavBar(),
    );
  }

  /// Build animated widget with configurable animation
  Widget _buildAnimatedWidget({
    required Widget child,
    required Duration delay,
    AnimationType animationType = AnimationType.fade,
    Duration duration = const Duration(milliseconds: 600),
  }) {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, animatedChild) {
        // Calculate animation progress with delay
        final delayProgress = (_animationController.value * 1000 - delay.inMilliseconds) / duration.inMilliseconds;
        final progress = delayProgress.clamp(0.0, 1.0);

        // Apply easing curve
        final easedProgress = Curves.easeOut.transform(progress);

        switch (animationType) {
          case AnimationType.fade:
            return Opacity(
              opacity: easedProgress,
              child: child,
            );
          case AnimationType.slideUp:
            return Transform.translate(
              offset: Offset(0, 30 * (1 - easedProgress)),
              child: Opacity(
                opacity: easedProgress,
                child: child,
              ),
            );
          case AnimationType.slideLeft:
            return Transform.translate(
              offset: Offset(50 * (1 - easedProgress), 0),
              child: Opacity(
                opacity: easedProgress,
                child: child,
              ),
            );
          case AnimationType.scale:
            return Transform.scale(
              scale: 0.8 + (0.2 * easedProgress),
              child: Opacity(
                opacity: easedProgress,
                child: child,
              ),
            );
        }
      },
      child: child,
    );
  }

  Widget _buildCustomBottomNavBar() {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.bottomCenter,
      children: [
        // Barre de navigation principale
        Container(
          height: 70,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 20,
                offset: const Offset(0, -5),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            ),
            child: CustomPaint(
              painter: WaveNotchPainter(),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppColors.primaryOrange,
                      AppColors.primaryOrangeDark,
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),

        // Bouton central surélevé (Quiz) - DESCEND DU HAUT
        Positioned(
          top: -30, // Positionné au-dessus de la barre
          child: GestureDetector(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Quiz - À implémenter'),
                  duration: Duration(seconds: 1),
                ),
              );
            },
            child: Container(
              width: 65,
              height: 65,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.primaryOrangeDark,
                    AppColors.primaryOrange,
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primaryOrange.withValues(alpha: 0.5),
                    blurRadius: 25,
                    spreadRadius: 3,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Container(
                margin: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.3),
                    width: 2,
                  ),
                ),
                child: const Icon(
                  Icons.quiz_rounded,
                  color: Colors.white,
                  size: 30,
                  weight: 600,
                ),
              ),
            ),
          ),
        ),

        // Items de navigation
        SizedBox(
          height: 70,
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Item Générale
                  Expanded(
                    child: _buildNavItem(
                      icon: Icons.home_rounded,
                      label: 'Générale',
                      isSelected: true,
                      onTap: () {},
                    ),
                  ),

                  // Spacer pour le bouton central
                  const SizedBox(width: 80),

                  // Item Résultats
                  Expanded(
                    child: _buildNavItem(
                      icon: Icons.bar_chart_rounded,
                      label: 'Résultats',
                      isSelected: false,
                      onTap: _navigateToStats,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: isSelected
                      ? Colors.white.withValues(alpha: 0.25)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: Colors.white,
                  size: isSelected ? 24 : 22,
                ),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                color: Colors.white,
                fontSize: isSelected ? 11 : 10,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                height: 1.0, // Contrôle la hauteur de ligne
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  /// Build horizontal scrollable contest section with 2 rows
  /// Build horizontal scrollable contest section with 2 rows
  Widget _buildHorizontalContestSection(List<ContestCardVM> contests) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 430, // Hauteur augmentée
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacing16),
            physics: const BouncingScrollPhysics(), // Animation fluide
            itemCount: (contests.length / 2).ceil(),
            itemBuilder: (context, columnIndex) {
              final firstIndex = columnIndex * 2;
              final secondIndex = firstIndex + 1;

              return Padding(
                padding: EdgeInsets.only(
                  right: columnIndex < (contests.length / 2).ceil() - 1
                      ? 5 // Espacement réduit entre les colonnes
                      : 0,
                ),
                child: Column(
                  children: [
                    // Première carte
                    if (firstIndex < contests.length)
                      SizedBox(
                        width: 160, // Largeur augmentée
                        height: 210, // Hauteur augmentée
                        child: _buildCompactContestCard(
                          contests[firstIndex],
                          firstIndex,
                        ),
                      ),

                    const SizedBox(height: 8), // Espacement réduit entre les rangées

                    // Deuxième carte
                    if (secondIndex < contests.length)
                      SizedBox(
                        width: 160, // Largeur augmentée
                        height: 210, // Hauteur augmentée
                        child: _buildCompactContestCard(
                          contests[secondIndex],
                          secondIndex,
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        ),
        const SizedBox(height: AppTheme.spacing12),
      ],
    );
  }

  /// Build compact contest card with image
  Widget _buildCompactContestCard(ContestCardVM contest, int index) {
    return GestureDetector(
      onTap: () => _navigateToContestDetails(contest),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(AppTheme.radiusLarge),
          border: Border.all(
            color: AppColors.grey200,
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.grey300.withValues(alpha: 0.4),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Picture area with professional background
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(AppTheme.radiusLarge - 2),
              ),
              child: Container(
                height: 90,
                width: double.infinity,
                color: AppColors.grey50, // Professional light background
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Subtle accent line on top
                    Positioned(
                      top: 0,
                      left: 0,
                      right: 0,
                      child: Container(
                        height: 4,
                        color: AppColors.secondaryGreen,
                      ),
                    ),
                    // Large emoji/icon
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          contest.emoji,
                          style: const TextStyle(fontSize: 42),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Content section
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(AppTheme.spacing12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Title
                    Expanded(
                      child: Text(
                        contest.title,
                        style: AppTypography.bodyMedium.copyWith(
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                          height: 1.2,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),

                    const SizedBox(height: AppTheme.spacing8),

                    // Category badge with professional styling
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppTheme.spacing8,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.secondaryGreen.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: AppColors.secondaryGreen.withValues(alpha: 0.3),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            contest.categoryEmoji,
                            style: const TextStyle(fontSize: 12),
                          ),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(
                              contest.category,
                              style: AppTypography.labelSmall.copyWith(
                                color: AppColors.secondaryGreen,
                                fontWeight: FontWeight.w600,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: AppTheme.spacing8),

                    // Favorite button
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _state = _state.copyWith(
                            recommendedContests: [
                              for (final c in _state.recommendedContests)
                                if (c.id == contest.id)
                                  ContestCardVM(
                                    id: c.id,
                                    title: c.title,
                                    emoji: c.emoji,
                                    category: c.category,
                                    categoryEmoji: c.categoryEmoji,
                                    isFavorite: !c.isFavorite,
                                  )
                                else
                                  c,
                            ],
                          );
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: contest.isFavorite
                              ? AppColors.primaryOrange.withValues(alpha: 0.15)
                              : AppColors.grey100,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: contest.isFavorite
                                ? AppColors.primaryOrange.withValues(alpha: 0.4)
                                : AppColors.grey200,
                          ),
                        ),
                        child: Icon(
                          contest.isFavorite
                              ? Icons.favorite
                              : Icons.favorite_border,
                          size: 16,
                          color: contest.isFavorite
                              ? AppColors.primaryOrange
                              : AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }



  /// Build professional orange info cards section
  Widget _buildInfoCardsSection() {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: AppTheme.spacing16,
        vertical: AppTheme.spacing16,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primaryOrange,
            AppColors.primaryOrangeDark,
          ],
        ),
        borderRadius: BorderRadius.circular(AppTheme.radiusLarge),
        boxShadow: AppTheme.shadowMedium,
      ),
      padding: const EdgeInsets.all(AppTheme.spacing20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          Text(
            'Votre Progression',
            style: AppTypography.headlineMedium.copyWith(
              color: AppColors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppTheme.spacing20),
          // Info cards row
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: _navigateToStats,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.white.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
                      border: Border.all(
                        color: AppColors.white.withValues(alpha: 0.2),
                      ),
                    ),
                    padding: const EdgeInsets.all(AppTheme.spacing16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppColors.white.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text(
                            '📈',
                            style: TextStyle(fontSize: 24),
                          ),
                        ),
                        const SizedBox(height: AppTheme.spacing12),
                        Text(
                          'Succès QCM',
                          style: AppTypography.bodySmall.copyWith(
                            color: AppColors.white.withValues(alpha: 0.8),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${_state.successRate.toStringAsFixed(1)}%',
                          style: AppTypography.displaySmall.copyWith(
                            color: AppColors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'du cours',
                          style: AppTypography.bodySmall.copyWith(
                            color: AppColors.white.withValues(alpha: 0.7),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: AppTheme.spacing16),
              Expanded(
                child: GestureDetector(
                  onTap: _navigateToDocuments,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.white.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
                      border: Border.all(
                        color: AppColors.white.withValues(alpha: 0.2),
                      ),
                    ),
                    padding: const EdgeInsets.all(AppTheme.spacing16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppColors.white.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text(
                            '⬇️',
                            style: TextStyle(fontSize: 24),
                          ),
                        ),
                        const SizedBox(height: AppTheme.spacing12),
                        Text(
                          'Documents',
                          style: AppTypography.bodySmall.copyWith(
                            color: AppColors.white.withValues(alpha: 0.8),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${_state.recentDocsCount}',
                          style: AppTypography.displaySmall.copyWith(
                            color: AppColors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Derniers',
                          style: AppTypography.bodySmall.copyWith(
                            color: AppColors.white.withValues(alpha: 0.7),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Build the greeting header with user profile
  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(AppTheme.spacing16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Bonjour ${_state.greetingName ?? 'Utilisateur'}',
                style: AppTypography.headlineLarge.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Bienvenue sur le portail de préparation',
                style: AppTypography.bodySmall.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.primaryOrange.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
            ),
            child: const Center(
              child: Text(
                '👤',
                style: TextStyle(fontSize: 24),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Build contest card with animation (old method - kept for compatibility)
  Widget _buildContestCardWithAnimation(ContestCardVM contest, int index) {
    return ScaleTransition(
      scale: Tween<double>(begin: 0.8, end: 1.0).animate(
        CurvedAnimation(
          parent: _animationController,
          curve: Interval(
            (index * 0.1).clamp(0.0, 1.0),
            ((index + 1) * 0.1).clamp(0.0, 1.0),
            curve: Curves.easeOut,
          ),
        ),
      ),
      child: ContestCard(
        contest: contest,
        onTap: () => _navigateToContestDetails(contest),
        onFavoriteTap: () {
          setState(() {
            _state = _state.copyWith(
              recommendedContests: [
                for (final c in _state.recommendedContests)
                  if (c.id == contest.id)
                    ContestCardVM(
                      id: c.id,
                      title: c.title,
                      emoji: c.emoji,
                      category: c.category,
                      categoryEmoji: c.categoryEmoji,
                      isFavorite: !c.isFavorite,
                    )
                  else
                    c,
              ],
            );
          });
        },
      ),
    );
  }
}


// Custom painter pour créer l'encoche au centre
class WaveNotchPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final path = Path();

    // Hauteur et largeur de l'encoche
    const notchRadius = 40.0;
    final notchCenterX = size.width / 2;
    const notchMargin = 8.0;

    // Commencer en haut à gauche
    path.moveTo(0, 0);

    // Ligne jusqu'au début de l'encoche
    path.lineTo(notchCenterX - notchRadius - notchMargin, 0);

    // Courbe gauche de l'encoche (descente)
    path.quadraticBezierTo(
      notchCenterX - notchRadius - notchMargin / 2,
      0,
      notchCenterX - notchRadius + notchMargin,
      notchRadius / 3,
    );

    // Courbe vers le centre (creux pour le bouton)
    path.arcToPoint(
      Offset(notchCenterX + notchRadius - notchMargin, notchRadius / 3),
      radius: const Radius.circular(notchRadius - notchMargin),
      clockwise: false,
    );

    // Courbe droite de l'encoche (remontée)
    path.quadraticBezierTo(
      notchCenterX + notchRadius + notchMargin / 2,
      0,
      notchCenterX + notchRadius + notchMargin,
      0,
    );

    // Ligne jusqu'à la droite
    path.lineTo(size.width, 0);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}