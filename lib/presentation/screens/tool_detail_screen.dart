import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:heroicons/heroicons.dart';
import 'package:go_router/go_router.dart';
import 'package:learn_ai/l10n/app_localizations.dart';
import '../../logic/providers.dart';
import '../common_widgets/ui_components.dart';
import '../../data/models/tool.dart';

class ToolDetailScreen extends ConsumerWidget {
  final String toolId;

  const ToolDetailScreen({super.key, required this.toolId});

  Future<void> _launchUrl(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final toolsAsync = ref.watch(toolsProvider);
    final locale = ref.watch(localeProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(''), // Dynamic based on tool
        leading: IconButton(
          icon: const HeroIcon(HeroIcons.arrowLeft),
          onPressed: () => context.pop(),
        ),
      ),
      body: toolsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
        data: (tools) {
          try {
            final tool = tools.firstWhere((t) => t.id == toolId);
            return SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Center(
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      // In a real app, use Image.asset(tool.iconAsset)
                      // For now, using a placeholder icon if asset validation fails
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Image.asset(
                          tool.iconAsset,
                          fit: BoxFit.contain,
                          errorBuilder: (c, o, s) => const Icon(Icons.bolt,
                              color: Colors.orange, size: 60),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Center(
                    child: Text(
                      tool.name,
                      style:
                          Theme.of(context).textTheme.headlineMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Pricing Badge
                  Row(
                    children: [
                      Text(
                        '${l10n.labelPricing}: ',
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primaryContainer,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          tool.pricing,
                          style: TextStyle(
                            color: Theme.of(context)
                                .colorScheme
                                .onPrimaryContainer,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Categories
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: tool.category.map((cat) {
                      return Chip(
                        label: Text(cat),
                        backgroundColor: Theme.of(context)
                            .colorScheme
                            .surfaceContainerHighest,
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 24),

                  // Description
                  Text(
                    tool.description.get(locale),
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          height: 1.6,
                        ),
                  ),
                  const SizedBox(height: 48),

                  // Action Button
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: PrimaryButton(
                      text: l10n.btnVisitWebsite,
                      icon: HeroIcons.arrowTopRightOnSquare,
                      onPressed: () => _launchUrl(tool.websiteUrl),
                    ),
                  ),
                ],
              ),
            );
          } catch (e) {
            return const Center(child: Text('Tool not found'));
          }
        },
      ),
    );
  }
}
