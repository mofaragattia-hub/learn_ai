import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/repositories/data_repository.dart';
import '../data/models/tool.dart';
import '../data/models/use_case.dart';
import '../data/models/category.dart';


// Locale Provider
class LocaleNotifier extends StateNotifier<Locale> {
  LocaleNotifier() : super(const Locale('en'));

  void setLocale(Locale locale) {
    state = locale;
  }

  void toggleLocale() {
    state = state.languageCode == 'en'
        ? const Locale('ar')
        : const Locale('en');
  }
}

final localeProvider = StateNotifierProvider<LocaleNotifier, Locale>((ref) {
  return LocaleNotifier();
});

// Data Repository Provider
final dataRepositoryProvider = Provider<DataRepository>(
  (ref) => DataRepository(),
);

// Content Providers
final toolsProvider = FutureProvider<List<Tool>>((ref) async {
  return ref.watch(dataRepositoryProvider).getTools();
});

final useCasesProvider = FutureProvider<List<UseCase>>((ref) async {
  return ref.watch(dataRepositoryProvider).getUseCases();
});

final categoriesProvider = FutureProvider<List<Category>>((ref) async {
  return ref.watch(dataRepositoryProvider).getCategories();
});

// Filtered Use Cases by Category
final useCasesByCategoryProvider = FutureProvider.family<List<UseCase>, String>((
  ref,
  categoryId,
) async {
  final allUseCases = await ref.watch(useCasesProvider.future);
  // Note: This is a simplification. Usually we'd map category IDs to use cases.
  // For this MVP, we might need to match "target_audience" to category ID parts
  // e.g. "cat_student" matches "student"
  // Let's implement a simple mapping
  final audience = categoryId.replaceFirst('cat_', '');
  return allUseCases.where((uc) => uc.targetAudience == audience).toList();
});
