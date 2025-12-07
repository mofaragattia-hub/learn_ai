import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../logic/providers.dart';
import '../common_widgets/ui_components.dart';
import '../../data/models/tool.dart'; // LocalizedStringExtension

class CategoryScreen extends ConsumerWidget {
  final String categoryId;

  const CategoryScreen({super.key, required this.categoryId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final useCasesAsync = ref.watch(useCasesByCategoryProvider(categoryId));
    final categoriesAsync = ref.watch(categoriesProvider);
    final locale = ref.watch(localeProvider);

    final categoryName = categoriesAsync.maybeWhen(
      data: (cats) => cats
          .firstWhere((c) => c.id == categoryId, orElse: () => cats[0])
          .name
          .get(locale),
      orElse: () => '',
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(categoryName),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: useCasesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
        data: (useCases) {
          if (useCases.isEmpty) {
            return const Center(
              child: Text('No prompts found for this category.'),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: useCases.length,
            itemBuilder: (context, index) {
              final uc = useCases[index];
              return CustomCard(
                onTap: () =>
                    context.pushNamed('usecase', pathParameters: {'id': uc.id}),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      uc.title.get(locale),
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      uc.problemStatement.get(locale),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium?.copyWith(color: Colors.grey[700]),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Chip(
                          label: Text(
                            uc.toolId,
                            style: const TextStyle(fontSize: 10),
                          ),
                          padding: EdgeInsets.zero,
                          visualDensity: VisualDensity.compact,
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
