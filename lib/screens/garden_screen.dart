import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/focus_state.dart';
import '../theme/focus_theme.dart';

class GardenScreen extends StatelessWidget {
  const GardenScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<FocusState>(context);
    final theme = Theme.of(context);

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
            // Screen Header
            Text(
              'Your Focus Garden',
              style: theme.textTheme.displayLarge?.copyWith(fontSize: 28),
            ),
            const SizedBox(height: 16),

            // AI Companion Feedback Chat Box
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFE8EFF1),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: Colors.white, width: 1.5),
              ),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                        colors: [Color(0xFFE5DEFF), Color(0xFFB0E0E6)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: const Center(
                      child: Text('🤖', style: TextStyle(fontSize: 24)),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      "\"I'm feeling so much more vibrant today! Your focus is contagious.\"",
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: FocusTheme.darkCharcoal,
                        fontStyle: FontStyle.italic,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Milestones Box
            Container(
              padding: const EdgeInsets.all(24),
              decoration: FocusTheme.pebbleCardDecoration(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'WEEKLY BLOOM',
                        style: theme.textTheme.labelLarge?.copyWith(fontSize: 11),
                      ),
                      Text(
                        '2/3 Plants Complete',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: FocusTheme.primaryFocus,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const LinearProgressIndicator(
                    value: 0.66,
                    backgroundColor: Color(0xFFE8EFF1),
                    valueColor: AlwaysStoppedAnimation<Color>(FocusTheme.primaryFocus),
                    minHeight: 8,
                    borderRadius: BorderRadius.all(Radius.circular(99)),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "Next growth phase in 350 focus minutes",
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: FocusTheme.onSurfaceVariant.withOpacity(0.7),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Plants Grid Section Title
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Achievements',
                  style: theme.textTheme.headlineMedium,
                ),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    'VIEW ALL',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: FocusTheme.primaryFocus,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Plant Grid Cards
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: state.gardenPlants.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.9,
              ),
              itemBuilder: (context, index) {
                final plant = state.gardenPlants[index];
                return _buildPlantCard(context, plant);
              },
            ),
            const SizedBox(height: 80), // extra padding for bottom navigation
          ],
        ),
      ),
    );
  }

  Widget _buildPlantCard(BuildContext context, GardenPlant plant) {
    final theme = Theme.of(context);
    final isGrown = plant.growthProgress >= 1.0;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: FocusTheme.pebbleCardDecoration(
        color: isGrown ? const Color(0xFFF4FDF6) : Colors.white, // light green wash if grown
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Emoji Pot rendering
          Center(
            child: Stack(
              alignment: Alignment.bottomCenter,
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isGrown 
                      ? FocusTheme.tertiaryGrowth.withOpacity(0.2) 
                      : const Color(0xFFE8EFF1),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    plant.emoji,
                    style: const TextStyle(fontSize: 36),
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          Text(
            plant.name,
            style: theme.textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  isGrown ? 'Fully Bloomed' : 'Growing',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontSize: 12,
                    color: isGrown ? FocusTheme.tertiaryGrowthDark : FocusTheme.onSurfaceVariant.withOpacity(0.7),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                '${(plant.growthProgress * 100).toInt()}%',
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: isGrown ? FocusTheme.tertiaryGrowthDark : FocusTheme.primaryFocus,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: plant.growthProgress,
            backgroundColor: const Color(0xFFE8EFF1),
            valueColor: AlwaysStoppedAnimation<Color>(
              isGrown ? FocusTheme.tertiaryGrowthDark : FocusTheme.primaryFocus,
            ),
            minHeight: 4,
            borderRadius: const BorderRadius.all(Radius.circular(99)),
          ),
        ],
      ),
    );
  }
}
