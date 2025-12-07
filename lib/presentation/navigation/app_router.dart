import 'package:go_router/go_router.dart';
import '../screens/home_screen.dart';
import '../screens/category_screen.dart';
import '../screens/use_case_detail_screen.dart';
import '../screens/settings_screen.dart';
import '../screens/tool_detail_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
      routes: [
        GoRoute(
          path: 'category/:id',
          name: 'category',
          builder: (context, state) {
            final id = state.pathParameters['id']!;
            return CategoryScreen(categoryId: id);
          },
        ),
        GoRoute(
          path: 'usecase/:id',
          name: 'usecase',
          builder: (context, state) {
            final id = state.pathParameters['id']!;
            return UseCaseDetailScreen(useCaseId: id);
          },
        ),
        GoRoute(
          path: 'tool/:id',
          name: 'tool',
          builder: (context, state) {
            final id = state.pathParameters['id']!;
            return ToolDetailScreen(toolId: id);
          },
        ),
        GoRoute(
          path: 'settings',
          name: 'settings',
          builder: (context, state) => const SettingsScreen(),
        ),
      ],
    ),
  ],
);
