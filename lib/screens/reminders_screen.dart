import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/focus_state.dart';
import '../theme/focus_theme.dart';

class RemindersScreen extends StatelessWidget {
  const RemindersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<FocusState>(context);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: FocusTheme.darkCharcoal),
          onPressed: () {
            state.setScreen(ActiveScreen.dashboard);
          },
        ),
        title: Text(
          'FocusFlow',
          style: theme.textTheme.displayLarge?.copyWith(fontSize: 24),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Text(
              'Gentle Reminders',
              style: theme.textTheme.displayLarge?.copyWith(fontSize: 28),
            ),
            const SizedBox(height: 16),

            // AI Companion Question Box
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFFE5DEFF).withOpacity(0.4), // primaryFocus container wash
                borderRadius: BorderRadius.circular(32),
                border: Border.all(color: FocusTheme.primaryFocus.withOpacity(0.2), width: 1.5),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: [Color(0xFFE5DEFF), Color(0xFFB0E0E6)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: const Center(
                          child: Text('🤖', style: TextStyle(fontSize: 22)),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'Still with me? Let\'s continue 😊',
                        style: theme.textTheme.headlineMedium?.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: FocusTheme.primaryFocus,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'You\'ve been focused for 25 minutes. How are you feeling right now?',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: FocusTheme.darkCharcoal,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Response Cards
            _buildReminderOption(
              context,
              'Keep going',
              'I\'m in the flow and feeling great!',
              Icons.bolt,
              const Color(0xFFE5DEFF),
              FocusTheme.primaryFocus,
              () {
                state.setScreen(ActiveScreen.dashboard);
              },
            ),
            const SizedBox(height: 16),
            _buildReminderOption(
              context,
              'Take a break',
              'Just 5 minutes to breathe and stretch.',
              Icons.coffee,
              const Color(0xFFB0E0E6).withOpacity(0.4),
              FocusTheme.secondaryFlowDark,
              () {
                // Return to dashboard
                state.setScreen(ActiveScreen.dashboard);
              },
            ),
            const SizedBox(height: 16),
            _buildReminderOption(
              context,
              'Adjust task',
              'Let\'s make this a little easier.',
              Icons.tune,
              const Color(0xFFAFEBC2).withOpacity(0.4),
              FocusTheme.tertiaryGrowthDark,
              () {
                // Trigger low energy tasks switch
                state.selectEnergyLevel('Low energy');
                state.setScreen(ActiveScreen.dashboard);
              },
            ),
            const SizedBox(height: 32),

            // Current Session Information card
            Container(
              padding: const EdgeInsets.all(24),
              decoration: FocusTheme.pebbleCardDecoration(),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Current Session',
                        style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        state.activeTask?.title ?? 'Deep Work Focus',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: FocusTheme.onSurfaceVariant.withOpacity(0.7),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE8EFF1),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      '${state.activeTask?.durationMinutes ?? 25} mins',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: FocusTheme.darkCharcoal,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget _buildReminderOption(
    BuildContext context,
    String title,
    String description,
    IconData icon,
    Color bgColor,
    Color iconColor,
    VoidCallback onTap,
  ) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: FocusTheme.pebbleCardDecoration(),
        child: Row(
          children: [
            // Icon container
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                icon,
                color: iconColor,
                size: 26,
              ),
            ),
            const SizedBox(width: 20),
            // Text Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: FocusTheme.darkCharcoal,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontSize: 13,
                      color: FocusTheme.onSurfaceVariant.withOpacity(0.8),
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right,
              color: FocusTheme.outlineVariant,
            )
          ],
        ),
      ),
    );
  }
}
