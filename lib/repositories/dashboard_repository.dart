import '../models/dashboard_models.dart';

/// Abstract repository for dashboard data
abstract class DashboardRepository {
  Future<String> getGreetingName();
  Future<double> getSuccessRate();
  Future<int> getRecentDocsCount();
  Future<List<ContestCardVM>> getAllContests();
  Future<List<ContestCardVM>> getFavoriteContests();
}

/// Mock implementation of dashboard repository
class DashboardRepositoryImpl implements DashboardRepository {
  @override
  Future<String> getGreetingName() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return 'Jean';
  }

  @override
  Future<double> getSuccessRate() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return 72.5;
  }

  @override
  Future<int> getRecentDocsCount() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return 5;
  }

  @override
  Future<List<ContestCardVM>> getAllContests() async {
    await Future.delayed(const Duration(milliseconds: 800));
    return [
      ContestCardVM(
        id: '1',
        title: 'CAFOP 2025',
        emoji: '🎓',
        category: 'Enseignement',
        categoryEmoji: '📚',
        isFavorite: true,
      ),
      ContestCardVM(
        id: '2',
        title: 'ENA Côte d\'Ivoire',
        emoji: '🏛️',
        category: 'Administration',
        categoryEmoji: '🏢',
        isFavorite: false,
      ),
      ContestCardVM(
        id: '3',
        title: 'Concours Police',
        emoji: '🚓',
        category: 'Sécurité',
        categoryEmoji: '👮',
        isFavorite: true,
      ),
      ContestCardVM(
        id: '4',
        title: 'Douanes & Impôts',
        emoji: '💼',
        category: 'Finance',
        categoryEmoji: '💰',
        isFavorite: false,
      ),
      ContestCardVM(
        id: '5',
        title: 'Santé Publique',
        emoji: '⚕️',
        category: 'Santé',
        categoryEmoji: '🏥',
        isFavorite: true,
      ),
      ContestCardVM(
        id: '6',
        title: 'Électricité CI',
        emoji: '⚡',
        category: 'Énergie',
        categoryEmoji: '🔌',
        isFavorite: false,
      ),
    ];
  }

  @override
  Future<List<ContestCardVM>> getFavoriteContests() async {
    final all = await getAllContests();
    return all.where((c) => c.isFavorite).toList();
  }
}
