// lib/screens/home_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/goal.dart';
import '../providers/goals_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/goal_card.dart';
import '../widgets/challenge_card.dart';
import 'create_goal_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<GoalsProvider>(
        builder: (context, provider, _) {
          final goals = provider.goals;
          return CustomScrollView(
            slivers: [
              // ── Header ──────────────────────────────────────
              SliverToBoxAdapter(
                child: Container(
                  color: AppColors.primary,
                  padding: EdgeInsets.fromLTRB(
                    20,
                    MediaQuery.of(context).padding.top + 16,
                    20,
                    24,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Hey, Alex 👋',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${goals.length} goal${goals.length != 1 ? 's' : ''} active today',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text('🔥', style: TextStyle(fontSize: 14)),
                            const SizedBox(width: 6),
                            Text(
                              '${provider.streakDays}-day streak',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // ── Body ─────────────────────────────────────────
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    // Active Goals section
                    const _SectionLabel('Active Goals'),
                    const SizedBox(height: 8),
                    if (goals.isEmpty)
                      _EmptyState(
                        onTap: () => _openCreate(context),
                      )
                    else
                      ...goals.map((goal) => Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: GoalCard(
                              goal: goal,
                              onMarkDone: () =>
                                  provider.markDayComplete(goal.id),
                              onDelete: () => provider.deleteGoal(goal.id),
                            ),
                          )),

                    const SizedBox(height: 8),
                    const _SectionLabel('Challenges'),
                    const SizedBox(height: 8),
                    const ChallengeCard(
                      title: '7-Day Focus Sprint',
                      subtitle: 'Stay off distractions for a week',
                      progress: '4 of 7',
                      color: AppColors.primary,
                    ),
                    const SizedBox(height: 10),
                    const ChallengeCard(
                      title: 'Morning Warrior',
                      subtitle: 'Wake up at 6 AM every day',
                      progress: '5 days done',
                      color: AppColors.orange,
                    ),
                  ]),
                ),
              ),
            ],
          );
        },
      ),

      // ── FAB ───────────────────────────────────────────────
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openCreate(context),
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  void _openCreate(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CreateGoalScreen()),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: const TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        color: AppColors.textMuted,
        letterSpacing: 0.8,
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final VoidCallback onTap;
  const _EmptyState({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppColors.primaryLight,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.borderColor),
        ),
        child: Column(
          children: [
            const Text('🎯', style: TextStyle(fontSize: 32)),
            const SizedBox(height: 8),
            const Text(
              'No goals yet!',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Tap + to create your first mini goal',
              style: TextStyle(fontSize: 12, color: AppColors.textMuted),
            ),
          ],
        ),
      ),
    );
  }
}