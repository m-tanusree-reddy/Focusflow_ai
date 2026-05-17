import 'dart:async';
import 'package:flutter/material.dart';

enum ActiveScreen {
  welcome,
  dashboard,
  taskBreakdown,
  focusMode,
  garden,
  progress,
  gentleReminders
}

class TaskItem {
  final String title;
  final int durationMinutes;
  final String category;
  bool isCompleted;

  TaskItem({
    required this.title,
    required this.durationMinutes,
    required this.category,
    this.isCompleted = false,
  });
}

class SubTask {
  final String title;
  bool isCompleted;

  SubTask({
    required this.title,
    this.isCompleted = false,
  });
}

class GardenPlant {
  final String name;
  final double growthProgress; // 0.0 to 1.0
  final String emoji;

  GardenPlant({
    required this.name,
    required this.growthProgress,
    required this.emoji,
  });
}

class FocusState extends ChangeNotifier {
  ActiveScreen _currentScreen = ActiveScreen.welcome;
  String _selectedGoal = 'Study';
  String _energyLevel = 'Okay';
  List<TaskItem> _tasks = [];
  
  TaskItem? _activeTask;
  List<SubTask> _subtasks = [];
  
  // Timer state
  int _timerDurationSeconds = 25 * 60; // default 25 mins
  int _secondsRemaining = 25 * 60;
  bool _isTimerRunning = false;
  Timer? _timer;
  
  // Garden & Progress statistics
  int _totalFocusMinutes = 24 * 60 + 15; // starting with 24h 15m as per Progress screen
  int _tasksCompletedCount = 42; // starting with 42 tasks completed
  List<GardenPlant> _gardenPlants = [
    GardenPlant(name: 'Lavender Bloom', growthProgress: 1.0, emoji: '🪻'),
    GardenPlant(name: 'Mint Shoot', growthProgress: 0.6, emoji: '🌱'),
    GardenPlant(name: 'Sunflower Bud', growthProgress: 0.3, emoji: '🌻'),
  ];

  // Getters
  ActiveScreen get currentScreen => _currentScreen;
  String get selectedGoal => _selectedGoal;
  String get energyLevel => _energyLevel;
  List<TaskItem> get tasks => _tasks;
  TaskItem? get activeTask => _activeTask;
  List<SubTask> get subtasks => _subtasks;
  int get secondsRemaining => _secondsRemaining;
  int get timerDurationSeconds => _timerDurationSeconds;
  bool get isTimerRunning => _isTimerRunning;
  int get totalFocusMinutes => _totalFocusMinutes;
  int get tasksCompletedCount => _tasksCompletedCount;
  List<GardenPlant> get gardenPlants => _gardenPlants;

  FocusState() {
    _generateTasks();
  }

  // Setters & Actions
  void setScreen(ActiveScreen screen) {
    _currentScreen = screen;
    notifyListeners();
  }

  void selectGoal(String goal) {
    _selectedGoal = goal;
    notifyListeners();
  }

  void selectEnergyLevel(String level) {
    _energyLevel = level;
    _generateTasks();
    notifyListeners();
  }

  void _generateTasks() {
    // Generate ADHD-friendly, low-arousal tasks based on energy level
    if (_energyLevel == 'Low energy') {
      _tasks = [
        TaskItem(title: 'Review Project Brief', durationMinutes: 5, category: 'Brainstorming'),
        TaskItem(title: 'Inbox Cleanup', durationMinutes: 15, category: 'Admin'),
        TaskItem(title: 'Water Plants', durationMinutes: 2, category: 'Physical'),
      ];
    } else if (_energyLevel == 'Okay') {
      _tasks = [
        TaskItem(title: 'Prepare AI Assignment', durationMinutes: 25, category: 'Academic'),
        TaskItem(title: 'Organize Study Guide', durationMinutes: 15, category: 'Study'),
        TaskItem(title: 'Reply to Urgent Emails', durationMinutes: 10, category: 'Admin'),
      ];
    } else {
      // Motivated
      _tasks = [
        TaskItem(title: 'Write Essay Draft', durationMinutes: 45, category: 'Creative'),
        TaskItem(title: 'Review Machine Learning Notes', durationMinutes: 30, category: 'Study'),
        TaskItem(title: 'Cardio Sprint Session', durationMinutes: 20, category: 'Fitness'),
      ];
    }
  }

  void setActiveTask(TaskItem task) {
    _activeTask = task;
    // Generate specialized chunked-down list to relieve cognitive overwhelm
    if (task.title == 'Prepare AI Assignment') {
      _subtasks = [
        SubTask(title: 'Write for just 5 minutes'),
        SubTask(title: 'Outline the intro paragraph'),
        SubTask(title: 'Gather 3 AI research references'),
        SubTask(title: 'Draft thesis statement'),
      ];
    } else {
      _subtasks = [
        SubTask(title: 'Open workspace / materials'),
        SubTask(title: 'Focus on first item for 5 minutes'),
        SubTask(title: 'Check references'),
      ];
    }
    
    // Configure timer based on task duration
    _timerDurationSeconds = task.durationMinutes * 60;
    _secondsRemaining = _timerDurationSeconds;
    _isTimerRunning = false;
    _timer?.cancel();
    
    notifyListeners();
  }

  void toggleSubtask(int index) {
    if (index >= 0 && index < _subtasks.length) {
      _subtasks[index].isCompleted = !_subtasks[index].isCompleted;
      notifyListeners();
    }
  }

  void toggleTaskComplete(TaskItem task) {
    task.isCompleted = !task.isCompleted;
    if (task.isCompleted) {
      _tasksCompletedCount += 1;
    } else {
      _tasksCompletedCount -= 1;
    }
    notifyListeners();
  }

  // Timer controls
  void startTimer() {
    if (_isTimerRunning) return;
    _isTimerRunning = true;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        _secondsRemaining--;
        notifyListeners();
      } else {
        _onTimerComplete();
      }
    });
    notifyListeners();
  }

  void pauseTimer() {
    _isTimerRunning = false;
    _timer?.cancel();
    notifyListeners();
  }

  void skipTimer() {
    _onTimerComplete();
  }

  void resetTimer() {
    _isTimerRunning = false;
    _timer?.cancel();
    _secondsRemaining = _timerDurationSeconds;
    notifyListeners();
  }

  void _onTimerComplete() {
    _isTimerRunning = false;
    _timer?.cancel();
    
    // Add focus minutes
    int addedMinutes = (_timerDurationSeconds / 60).round();
    _totalFocusMinutes += addedMinutes;
    
    // Grow plants
    _growGardenPlants(addedMinutes);
    
    // Set active task complete
    if (_activeTask != null) {
      _activeTask!.isCompleted = true;
      _tasksCompletedCount += 1;
    }
    
    // Go to Garden to witness achievements
    _currentScreen = ActiveScreen.garden;
    notifyListeners();
  }

  void _growGardenPlants(int addedMinutes) {
    // Add a new flower or grow existing
    List<GardenPlant> updated = [];
    double growthInc = addedMinutes / 30.0; // 30 minutes to fully grow a plant
    
    for (var plant in _gardenPlants) {
      double newGrowth = plant.growthProgress + growthInc;
      if (newGrowth > 1.0) newGrowth = 1.0;
      updated.add(GardenPlant(name: plant.name, growthProgress: newGrowth, emoji: plant.emoji));
    }
    
    // If all plants are grown, sprout a new plant!
    if (updated.every((p) => p.growthProgress >= 1.0)) {
      updated.add(GardenPlant(name: 'Daisy Sprout', growthProgress: 0.1, emoji: '🌼'));
    }
    
    _gardenPlants = updated;
  }
}
