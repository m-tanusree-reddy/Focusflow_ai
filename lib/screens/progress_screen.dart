import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/focus_state.dart';
import '../theme/focus_theme.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<FocusState>(context);
    final theme = Theme.of(context);

    // Format total focus minutes into hours + minutes
    int hours = state.totalFocusMinutes ~/ 60;
    int mins = state.totalFocusMinutes % 60;
    String focusTimeString = '${hours}h ${mins}m';

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Text(
          'FocusFlow',
          style: theme.textTheme.displayLarge?.copyWith(fontSize: 24),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined, color: FocusTheme.darkCharcoal),
            onPressed: () {
              state.setScreen(ActiveScreen.gentleReminders);
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Screen Title + Welcome Nudge
            Text(
              'Your Progress',
              style: theme.textTheme.displayLarge?.copyWith(fontSize: 28),
            ),
            const SizedBox(height: 8),
            Text(
              'Looking good this week, Alex!',
              style: theme.textTheme.bodyLarge?.copyWith(
                color: FocusTheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 24),

            // Schedule optimization nudge (Evening Flow State Card)
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: FocusTheme.primaryFocus.withOpacity(0.08),
                borderRadius: BorderRadius.circular(32),
                border: Border.all(color: FocusTheme.primaryFocus.withOpacity(0.15), width: 1.5),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.nights_stay, color: FocusTheme.primaryFocus),
                      const SizedBox(width: 12),
                      Text(
                        'Evening Flow State',
                        style: theme.textTheme.headlineMedium?.copyWith(
                          fontSize: 18,
                          color: FocusTheme.primaryFocus,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'You focus better during evenings. Consider scheduling deep work after 6:00 PM today.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: FocusTheme.darkCharcoal,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Highlights Row (Total Focus & Tasks Closed)
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    height: 120,
                    decoration: FocusTheme.pebbleCardDecoration(
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Total Focus',
                          style: theme.textTheme.labelLarge?.copyWith(fontSize: 10),
                        ),
                        Text(
                          focusTimeString,
                          style: theme.textTheme.headlineMedium?.copyWith(fontSize: 22),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    height: 120,
                    decoration: FocusTheme.pebbleCardDecoration(
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Tasks Closed',
                          style: theme.textTheme.labelLarge?.copyWith(fontSize: 10),
                        ),
                        Text(
                          '${state.tasksCompletedCount} completed',
                          style: theme.textTheme.headlineMedium?.copyWith(fontSize: 18),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),

            // Weekly Highlights Custom Bar Chart
            Container(
              padding: const EdgeInsets.all(24),
              decoration: FocusTheme.pebbleCardDecoration(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Weekly Highlights',
                    style: theme.textTheme.headlineMedium?.copyWith(fontSize: 18),
                  ),
                  const SizedBox(height: 24),
                  // Chart Row
                  SizedBox(
                    height: 180,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        _buildBar(context, 'M', 0.4),
                        _buildBar(context, 'T', 0.7),
                        _buildBar(context, 'W', 0.5),
                        _buildBar(context, 'T', 0.9, isToday: true),
                        _buildBar(context, 'F', 0.3),
                        _buildBar(context, 'S', 0.2),
                        _buildBar(context, 'S', 0.4),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 80), // extra padding for bottom navigation
          ],
        ),
      ),
    );
  }

  Widget _buildBar(BuildContext context, String day, double progressFraction, {bool isToday = false}) {
    final theme = Theme.of(context);
    final barHeight = progressFraction * 130.0;

    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        // Rounded vertical bar
        Container(
          width: 24,
          height: barHeight,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(99),
            gradient: isToday
                ? FocusTheme.primaryGradient
                : LinearGradient(
                    colors: [
                      FocusTheme.primaryFocus.withOpacity(0.3),
                      FocusTheme.primaryFocus.withOpacity(0.5),
                    ],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
            boxShadow: isToday
                ? [
                    BoxShadow(
                      color: FocusTheme.primaryFocus.withOpacity(0.2),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    )
                  ]
                : null,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          day,
          style: theme.textTheme.labelLarge?.copyWith(
            fontWeight: isToday ? FontWeight.w800 : FontWeight.w500,
            color: isToday ? FocusTheme.primaryFocus : FocusTheme.darkCharcoal.withOpacity(0.6),
          ),
        ),
      ],
    );
  }
}
