// lib/main.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'providers/goals_provider.dart';
import 'theme/app_theme.dart';
import 'screens/onboarding_screen.dart';
import 'screens/main_shell.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final onboardingDone = prefs.getBool('onboarding_done') ?? false;

  runApp(MiniGoalsApp(showOnboarding: !onboardingDone));
}

class MiniGoalsApp extends StatelessWidget {
  final bool showOnboarding;
  const MiniGoalsApp({super.key, required this.showOnboarding});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => GoalsProvider(),
      child: MaterialApp(
        title: 'Mini Goals',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.theme,
        home: showOnboarding ? const OnboardingScreen() : const MainShell(),
      ),
    );
  }
}