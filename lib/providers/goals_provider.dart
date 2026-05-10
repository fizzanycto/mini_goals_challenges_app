// lib/providers/goals_provider.dart

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../models/goal.dart';

class GoalsProvider extends ChangeNotifier {
  List<Goal> _goals = [];
  final _uuid = const Uuid();

  List<Goal> get goals => _goals;

  int get streakDays {
    // Simple streak: count how many goals have completedDays > 0
    return _goals.where((g) => g.completedDays > 0).length;
  }

  GoalsProvider() {
    loadGoals();
  }

  Future<void> loadGoals() async {
    final prefs = await SharedPreferences.getInstance();
    final String? data = prefs.getString('goals');
    if (data != null) {
      final List decoded = jsonDecode(data);
      _goals = decoded.map((e) => Goal.fromJson(e)).toList();
      notifyListeners();
    }
  }

  Future<void> saveGoals() async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(_goals.map((g) => g.toJson()).toList());
    await prefs.setString('goals', encoded);
  }

  void addGoal({
    required String title,
    required String category,
    required int durationDays,
    String note = '',
    String reminderTime = '08:00',
  }) {
    final goal = Goal(
      id: _uuid.v4(),
      title: title,
      category: category,
      durationDays: durationDays,
      startDate: DateTime.now(),
      note: note,
      reminderTime: reminderTime,
    );
    _goals.add(goal);
    saveGoals();
    notifyListeners();
  }

  void markDayComplete(String goalId) {
    final goal = _goals.firstWhere((g) => g.id == goalId);
    if (goal.completedDays < goal.durationDays) {
      goal.completedDays++;
      saveGoals();
      notifyListeners();
    }
  }

  void deleteGoal(String goalId) {
    _goals.removeWhere((g) => g.id == goalId);
    saveGoals();
    notifyListeners();
  }
}