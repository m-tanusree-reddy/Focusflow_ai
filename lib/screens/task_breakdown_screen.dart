import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/focus_state.dart';
import '../theme/focus_theme.dart';

class TaskBreakdownScreen extends StatelessWidget {
  const TaskBreakdownScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<FocusState>(context);
    final theme = Theme.of(context);
    final task = state.activeTask;

    if (task == null) {
      return const Scaffold(
        body: Center(child: Text('No active task selected.')),
      );
    }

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
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title Block
                  Text(
                    task.title,
                    style: theme.textTheme.displayLarge?.copyWith(fontSize: 28),
                  ),
                  const SizedBox(height: 16),

                  // AI Suggestion Box
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: FocusTheme.primaryFocus.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: FocusTheme.primaryFocus.withOpacity(0.2), width: 1.5),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.auto_awesome,
                          color: FocusTheme.primaryFocus,
                          size: 24,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "AI Suggestion",
                                style: theme.textTheme.labelLarge?.copyWith(
                                  color: FocusTheme.primaryFocus,
                                  fontSize: 10,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "You've got this! Let's handle '${task.title}' one tiny piece at a time.",
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: FocusTheme.darkCharcoal,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Tips Cards Grid/Column
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          height: 140,
                          decoration: FocusTheme.pebbleCardDecoration(
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Icon(Icons.psychology_outlined, color: FocusTheme.primaryFocus),
                              Text(
                                "Breaking down tasks helps your brain feel less overwhelmed.",
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  fontSize: 13,
                                  height: 1.4,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          height: 140,
                          decoration: FocusTheme.pebbleCardDecoration(
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Icon(Icons.timer_outlined, color: FocusTheme.primaryFocus),
                              Text(
                                "Try the \"Pomodoro Sprint\": Just write for 5 minutes, then you get a treat!",
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  fontSize: 13,
                                  height: 1.4,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),

                  // Checklist Section Title
                  Text(
                    "Stuck on the intro?",
                    style: theme.textTheme.headlineMedium?.copyWith(fontSize: 20),
                  ),
                  const SizedBox(height: 16),

                  // Subtasks Card Container
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: FocusTheme.pebbleCardDecoration(),
                    child: ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: state.subtasks.length,
                      separatorBuilder: (context, index) => const Divider(
                        color: Color(0xFFF4FAFD),
                        height: 1,
                      ),
                      itemBuilder: (context, index) {
                        final sub = state.subtasks[index];
                        return ListTile(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                          leading: GestureDetector(
                            onTap: () => state.toggleSubtask(index),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 150),
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: sub.isCompleted ? FocusTheme.primaryFocus : Colors.transparent,
                                border: Border.all(
                                  color: sub.isCompleted ? FocusTheme.primaryFocus : FocusTheme.outlineVariant,
                                  width: 2,
                                ),
                              ),
                              child: sub.isCompleted
                                  ? const Icon(Icons.check, color: Colors.white, size: 14)
                                  : null,
                            ),
                          ),
                          title: Text(
                            sub.title,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              decoration: sub.isCompleted ? TextDecoration.lineThrough : null,
                              color: sub.isCompleted ? FocusTheme.darkCharcoal.withOpacity(0.5) : FocusTheme.darkCharcoal,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),

          // Primary Start Action Button
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            child: GestureDetector(
              onTap: () {
                state.setScreen(ActiveScreen.focusMode);
              },
              child: Container(
                width: double.infinity,
                height: 56,
                decoration: BoxDecoration(
                  gradient: FocusTheme.primaryGradient,
                  borderRadius: BorderRadius.circular(999),
                  boxShadow: [
                    BoxShadow(
                      color: FocusTheme.primaryFocus.withOpacity(0.3),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: const Center(
                  child: Text(
                    'Start Focus Session',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
