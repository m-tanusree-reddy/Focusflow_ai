import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/focus_state.dart';
import '../theme/focus_theme.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<FocusState>(context);
    final theme = Theme.of(context);

    // AI nudge message based on energy level
    String aiNudge = "You seem okay today. Let's keep a steady flow!";
    if (state.energyLevel == 'Low energy') {
      aiNudge = "You seem low energy today. Let's start small.";
    } else if (state.energyLevel == 'Motivated') {
      aiNudge = "Wow, your energy is amazing! Let's conquer a deep work sprint!";
    }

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
              // Go to gentle reminders / settings screen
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
            // Daily Focus & Current Mood Widgets Row
            Row(
              children: [
                // Daily Focus Card
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    height: 120,
                    decoration: FocusTheme.pebbleCardDecoration(
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'DAILY FOCUS',
                          style: theme.textTheme.labelLarge?.copyWith(fontSize: 10),
                        ),
                        Row(
                          children: [
                            const SizedBox(
                              width: 32,
                              height: 32,
                              child: CircularProgressIndicator(
                                value: 0.6,
                                strokeWidth: 4,
                                backgroundColor: Color(0xFFE8EFF1),
                                valueColor: AlwaysStoppedAnimation<Color>(FocusTheme.primaryFocus),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              '60%',
                              style: theme.textTheme.headlineMedium?.copyWith(fontSize: 20),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                // Current Mood Card
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    height: 120,
                    decoration: FocusTheme.pebbleCardDecoration(
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'CURRENT MOOD',
                          style: theme.textTheme.labelLarge?.copyWith(fontSize: 10),
                        ),
                        Row(
                          children: [
                            Text(
                              state.energyLevel == 'Low energy' ? '😴' : state.energyLevel == 'Okay' ? '🙂' : '⚡',
                              style: const TextStyle(fontSize: 28),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                state.energyLevel.split(' ')[0],
                                style: theme.textTheme.headlineMedium?.copyWith(
                                  fontSize: 16,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // AI Nudge Bubble Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFE8EFF1),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: Colors.white, width: 1.5),
              ),
              child: Row(
                children: [
                  const Text('🤖', style: TextStyle(fontSize: 28)),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      aiNudge,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: FocusTheme.darkCharcoal,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Top Tasks Section
            Text(
              'Top ${state.tasks.length} Tasks',
              style: theme.textTheme.headlineMedium,
            ),
            const SizedBox(height: 16),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: state.tasks.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final task = state.tasks[index];
                return _buildTaskCard(context, task, state);
              },
            ),
            const SizedBox(height: 32),

            // Today's Flow Section
            Text(
              "Today's Flow",
              style: theme.textTheme.headlineMedium,
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: FocusTheme.pebbleCardDecoration(),
              child: Column(
                children: [
                  _buildFlowStep(context, '1', 'Start with opening your notes.', true),
                  const SizedBox(height: 16),
                  _buildFlowStep(context, '2', 'Deep Work Block (Pomodoro Sprint)', false),
                ],
              ),
            ),
            const SizedBox(height: 80), // extra padding for sticky navigation bottom spacing
          ],
        ),
      ),
    );
  }

  Widget _buildTaskCard(BuildContext context, TaskItem task, FocusState state) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: () {
        state.setActiveTask(task);
        state.setScreen(ActiveScreen.taskBreakdown);
      },
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: FocusTheme.pebbleCardDecoration(),
        child: Row(
          children: [
            // Checkbox
            GestureDetector(
              onTap: () {
                state.toggleTaskComplete(task);
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: task.isCompleted ? FocusTheme.primaryFocus : Colors.transparent,
                  border: Border.all(
                    color: task.isCompleted ? FocusTheme.primaryFocus : FocusTheme.outlineVariant,
                    width: 2,
                  ),
                ),
                child: task.isCompleted
                    ? const Icon(Icons.check, color: Colors.white, size: 18)
                    : null,
              ),
            ),
            const SizedBox(width: 16),
            // Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.title,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      decoration: task.isCompleted ? TextDecoration.lineThrough : null,
                      color: task.isCompleted ? FocusTheme.darkCharcoal.withOpacity(0.5) : FocusTheme.darkCharcoal,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${task.durationMinutes} mins • ${task.category}',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: FocusTheme.onSurfaceVariant.withOpacity(0.7),
                      fontSize: 11,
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

  Widget _buildFlowStep(BuildContext context, String step, String desc, bool isCompleted) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isCompleted ? FocusTheme.primaryFocus.withOpacity(0.1) : const Color(0xFFE8EFF1),
            border: Border.all(
              color: isCompleted ? FocusTheme.primaryFocus : FocusTheme.outlineVariant.withOpacity(0.5),
              width: 1.5,
            ),
          ),
          child: Center(
            child: Text(
              step,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isCompleted ? FocusTheme.primaryFocus : FocusTheme.darkCharcoal,
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            desc,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: isCompleted ? FocusTheme.darkCharcoal.withOpacity(0.6) : FocusTheme.darkCharcoal,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
