import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/focus_state.dart';
import '../theme/focus_theme.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<FocusState>(context);
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Progress Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'STEP 1 OF 3',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: FocusTheme.darkCharcoal.withOpacity(0.5),
                      letterSpacing: 2.0,
                    ),
                  ),
                  Row(
                    children: [
                      Container(
                        width: 48,
                        height: 8,
                        decoration: BoxDecoration(
                          color: FocusTheme.primaryFocus,
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        width: 48,
                        height: 8,
                        decoration: BoxDecoration(
                          color: FocusTheme.outlineVariant.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        width: 48,
                        height: 8,
                        decoration: BoxDecoration(
                          color: FocusTheme.outlineVariant.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),

            // Main Content Area
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Companion + Greeting Block
                    Row(
                      children: [
                        // Dynamic 3D character avatar mock
                        Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                            gradient: const LinearGradient(
                              colors: [Color(0xFFE5DEFF), Color(0xFFB0E0E6)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: FocusTheme.primaryFocus.withOpacity(0.15),
                                blurRadius: 16,
                                offset: const Offset(0, 8),
                              )
                            ],
                          ),
                          child: const Center(
                            child: Text(
                              '🤖',
                              style: TextStyle(fontSize: 28),
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            "Let's make today easier 💙",
                            style: theme.textTheme.displayLarge?.copyWith(
                              fontSize: 26,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      "To help you focus, I'd love to know what's on your mind.",
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: FocusTheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Goal Selection
                    Text(
                      "What's your primary goal?",
                      style: theme.textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 16),
                    GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 1.3,
                      children: [
                        _buildGoalCard(context, 'Study', Icons.menu_book, state),
                        _buildGoalCard(context, 'Work', Icons.work_outline, state),
                        _buildGoalCard(context, 'Fitness', Icons.fitness_center, state),
                        _buildGoalCard(context, 'Personal Tasks', Icons.checklist_rtl, state),
                      ],
                    ),
                    const SizedBox(height: 32),

                    // Mood Selection
                    Text(
                      "How's your energy right now?",
                      style: theme.textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(child: _buildMoodCard(context, 'Low energy', '😴', state)),
                        const SizedBox(width: 12),
                        Expanded(child: _buildMoodCard(context, 'Okay', '🙂', state)),
                        const SizedBox(width: 12),
                        Expanded(child: _buildMoodCard(context, 'Motivated', '⚡', state)),
                      ],
                    ),
                    const SizedBox(height: 32),

                    // AI Nudge Card
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: const Color(0xFFAFEBC2).withOpacity(0.2), // secondary-container 20%
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: const Color(0xFFAFEBC2).withOpacity(0.5),
                          width: 1.5,
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.auto_awesome,
                            color: FocusTheme.tertiaryGrowthDark,
                            size: 24,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              "I'll adjust your tasks based on how you feel. Remember, it's okay to take it slow if you're feeling tired!",
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: FocusTheme.tertiaryGrowthDark,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),

            // Continue Button (Bottom Sticky)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
              child: GestureDetector(
                onTap: () {
                  state.setScreen(ActiveScreen.dashboard);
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
                      'Continue',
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
      ),
    );
  }

  Widget _buildGoalCard(BuildContext context, String goal, IconData icon, FocusState state) {
    final isSelected = state.selectedGoal == goal;
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: () => state.selectGoal(goal),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.all(20),
        decoration: isSelected
            ? FocusTheme.activeGoalCardDecoration
            : FocusTheme.pebbleCardDecoration(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.white : FocusTheme.primaryFocus,
              size: 28,
            ),
            Text(
              goal,
              style: theme.textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: isSelected ? Colors.white : FocusTheme.darkCharcoal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMoodCard(BuildContext context, String mood, String emoji, FocusState state) {
    final isSelected = state.energyLevel == mood;
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: () => state.selectEnergyLevel(mood),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        decoration: isSelected
            ? FocusTheme.activeMoodCardDecoration
            : FocusTheme.pebbleCardDecoration(borderRadius: BorderRadius.circular(24)),
        child: Column(
          children: [
            Text(
              emoji,
              style: const TextStyle(fontSize: 28),
            ),
            const SizedBox(height: 8),
            Text(
              mood,
              textAlign: TextAlign.center,
              style: theme.textTheme.labelLarge?.copyWith(
                fontSize: 11,
                fontWeight: FontWeight.w800,
                color: isSelected ? FocusTheme.primaryFocus : FocusTheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
