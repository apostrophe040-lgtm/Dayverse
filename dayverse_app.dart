import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../core/theme/app_theme.dart';
import '../features/home/presentation/home_screen.dart';
import '../features/dayflow/presentation/dayflow_screen.dart';
import '../features/mindspace/presentation/mindspace_screen.dart';
import '../features/goals/presentation/goals_screen.dart';
import '../features/profile/presentation/profile_screen.dart';

final _router = GoRouter(
  initialLocation: '/',
  routes: [
    ShellRoute(
      builder: (context, state, child) => AppShell(child: child),
      routes: [
        GoRoute(path: '/', builder: (_, __) => const HomeScreen()),
        GoRoute(path: '/dayflow', builder: (_, __) => const DayflowScreen()),
        GoRoute(path: '/mindspace', builder: (_, __) => const MindspaceScreen()),
        GoRoute(path: '/goals', builder: (_, __) => const GoalsScreen()),
        GoRoute(path: '/profile', builder: (_, __) => const ProfileScreen()),
      ],
    ),
  ],
);

class DayverseApp extends StatelessWidget {
  const DayverseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'DAYVERSE',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      routerConfig: _router,
    );
  }
}

class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.child});
  final Widget child;

  static const _locations = ['/', '/dayflow', '/mindspace', '/goals', '/profile'];
  static const _items = [
    (Icons.grid_view_rounded, 'Home'),
    (Icons.calendar_today_rounded, 'Dayflow'),
    (Icons.auto_awesome_rounded, 'Mindspace'),
    (Icons.flag_rounded, 'Goals'),
    (Icons.person_outline_rounded, 'You'),
  ];

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;
    final selected = _locations.indexOf(location).clamp(0, 4);
    return Scaffold(
      body: SafeArea(child: child),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selected,
        onDestinationSelected: (index) => context.go(_locations[index]),
        destinations: _items
            .map((item) => NavigationDestination(
                  icon: Icon(item.$1),
                  label: item.$2,
                ))
            .toList(),
      ),
    );
  }
}
