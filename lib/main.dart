import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'models/focus_state.dart';
import 'theme/focus_theme.dart';
import 'screens/welcome_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/task_breakdown_screen.dart';
import 'screens/focus_mode_screen.dart';
import 'screens/garden_screen.dart';
import 'screens/progress_screen.dart';
import 'screens/reminders_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => FocusState(),
      child: const FocusFlowApp(),
    ),
  );
}

class FocusFlowApp extends StatelessWidget {
  const FocusFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FocusFlow',
      theme: FocusTheme.themeData,
      debugShowCheckedModeBanner: false,
      home: const MainShell(),
    );
  }
}

class MainShell extends StatelessWidget {
  const MainShell({super.key});

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<FocusState>(context);
    final theme = Theme.of(context);

    // Switch between full screen experiences vs persistent tabbed experiences
    switch (state.currentScreen) {
      case ActiveScreen.welcome:
        return const WelcomeScreen();
      case ActiveScreen.taskBreakdown:
        return const TaskBreakdownScreen();
      case ActiveScreen.focusMode:
        return const FocusModeScreen();
      default:
        // Render tabbed pages inside a persistent visual quiet scaffolding
        return Scaffold(
          body: Stack(
            children: [
              // Active Screen Page View
              _getActivePage(state.currentScreen),

              // Custom Floating Pebble Bottom Navigation Bar
              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.only(left: 20, right: 20, bottom: 24),
                  child: Container(
                    height: 72,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.95), // glassmorphism effect
                      borderRadius: BorderRadius.circular(999), // full pill radius
                      border: Border.all(color: Colors.white.withOpacity(0.8), width: 1.5),
                      boxShadow: [
                        BoxShadow(
                          color: FocusTheme.primaryFocus.withOpacity(0.08),
                          blurRadius: 24,
                          spreadRadius: -4,
                          offset: const Offset(0, 12),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildNavItem(
                            context,
                            ActiveScreen.dashboard,
                            Icons.home_outlined,
                            Icons.home,
                            'Dashboard',
                            state,
                          ),
                          _buildNavItem(
                            context,
                            ActiveScreen.garden,
                            Icons.yard_outlined,
                            Icons.yard,
                            'Garden',
                            state,
                          ),
                          _buildNavItem(
                            context,
                            ActiveScreen.progress,
                            Icons.bar_chart_outlined,
                            Icons.bar_chart,
                            'Progress',
                            state,
                          ),
                          _buildNavItem(
                            context,
                            ActiveScreen.gentleReminders,
                            Icons.notifications_active_outlined,
                            Icons.notifications_active,
                            'Reminders',
                            state,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        );
    }
  }

  Widget _getActivePage(ActiveScreen screen) {
    switch (screen) {
      case ActiveScreen.dashboard:
        return const DashboardScreen();
      case ActiveScreen.garden:
        return const GardenScreen();
      case ActiveScreen.progress:
        return const ProgressScreen();
      case ActiveScreen.gentleReminders:
        return const RemindersScreen();
      default:
        return const DashboardScreen();
    }
  }

  Widget _buildNavItem(
    BuildContext context,
    ActiveScreen screen,
    IconData iconOutline,
    IconData iconSolid,
    String label,
    FocusState state,
  ) {
    final isSelected = state.currentScreen == screen;
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: () {
        state.setScreen(screen);
      },
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: isSelected
            ? BoxDecoration(
                color: FocusTheme.primaryFocus.withOpacity(0.08),
                borderRadius: BorderRadius.circular(999),
              )
            : null,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isSelected ? iconSolid : iconOutline,
              color: isSelected ? FocusTheme.primaryFocus : FocusTheme.darkCharcoal.withOpacity(0.5),
              size: 24,
            ),
            if (isSelected) ...[
              const SizedBox(width: 8),
              Text(
                label,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: FocusTheme.primaryFocus,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ]
          ],
        ),
      ),
    );
  }
}
