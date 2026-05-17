import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/focus_state.dart';
import '../theme/focus_theme.dart';

class FocusModeScreen extends StatefulWidget {
  const FocusModeScreen({super.key});

  @override
  State<FocusModeScreen> createState() => _FocusModeScreenState();
}

class _FocusModeScreenState extends State<FocusModeScreen> {
  @override
  void initState() {
    super.initState();
    // Auto-start timer when entering screen for a smooth ADHD focus kick-off
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<FocusState>(context, listen: false).startTimer();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<FocusState>(context);
    final theme = Theme.of(context);

    // Format remaining time
    int minutes = state.secondsRemaining ~/ 60;
    int seconds = state.secondsRemaining % 60;
    String timeString = '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';

    // Calculate progress fraction
    double progress = state.timerDurationSeconds > 0
        ? (state.timerDurationSeconds - state.secondsRemaining) / state.timerDurationSeconds
        : 0.0;

    return Scaffold(
      backgroundColor: FocusTheme.bgVisualQuieting,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              // Header with Exit/Cancel option
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.close, color: FocusTheme.darkCharcoal),
                    onPressed: () {
                      state.pauseTimer();
                      state.setScreen(ActiveScreen.taskBreakdown);
                    },
                  ),
                  Text(
                    state.activeTask?.category.toUpperCase() ?? 'FOCUS MODE',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: FocusTheme.darkCharcoal.withOpacity(0.5),
                      letterSpacing: 2.0,
                    ),
                  ),
                  const SizedBox(width: 48), // balance leading button
                ],
              ),
              const Spacer(),

              // Circular Progress Pomodoro Timer Visualizer
              Center(
                child: SizedBox(
                  width: 280,
                  height: 280,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Diffused Ambient Glow backing the progress circle
                      Container(
                        width: 240,
                        height: 240,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: FocusTheme.primaryFocus.withOpacity(0.12),
                              blurRadius: 48,
                              spreadRadius: 8,
                            )
                          ],
                        ),
                      ),
                      // Custom circular progress bar
                      SizedBox(
                        width: 260,
                        height: 260,
                        child: CircularProgressIndicator(
                          value: 1.0 - progress, // ticks downwards
                          strokeWidth: 10,
                          strokeCap: StrokeCap.round,
                          backgroundColor: const Color(0xFFE8EFF1),
                          valueColor: const AlwaysStoppedAnimation<Color>(FocusTheme.primaryFocus),
                        ),
                      ),
                      // Timer Text Display
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            timeString,
                            style: theme.textTheme.displayLarge?.copyWith(
                              fontSize: 54,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -1,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            state.activeTask?.title ?? "Deep Work",
                            textAlign: TextAlign.center,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: FocusTheme.darkCharcoal.withOpacity(0.7),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // Encouraging Micro-Copy Label
              Text(
                "You got this. One small step.",
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontStyle: FontStyle.italic,
                  color: FocusTheme.onSurfaceVariant,
                ),
              ),

              const Spacer(),

              // Interactive Controller Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Play / Pause Button
                  GestureDetector(
                    onTap: () {
                      if (state.isTimerRunning) {
                        state.pauseTimer();
                      } else {
                        state.startTimer();
                      }
                    },
                    child: Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        gradient: FocusTheme.primaryGradient,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: FocusTheme.primaryFocus.withOpacity(0.3),
                            blurRadius: 16,
                            offset: const Offset(0, 6),
                          )
                        ],
                      ),
                      child: Icon(
                        state.isTimerRunning ? Icons.pause : Icons.play_arrow,
                        color: Colors.white,
                        size: 36,
                      ),
                    ),
                  ),
                  const SizedBox(width: 24),
                  
                  // Skip Session Button (Simulate completion / success)
                  GestureDetector(
                    onTap: () {
                      state.skipTimer();
                    },
                    child: Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(color: const Color(0xFFE8EFF1), width: 1.5),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.03),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          )
                        ],
                      ),
                      child: const Icon(
                        Icons.skip_next_outlined,
                        color: FocusTheme.darkCharcoal,
                        size: 24,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 48),
            ],
          ),
        ),
      ),
    );
  }
}
