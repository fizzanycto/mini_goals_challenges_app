// lib/screens/goals_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/goals_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/goal_card.dart';
import '../widgets/category_filter_row.dart';
import 'create_goal_screen.dart';

class GoalsScreen extends StatefulWidget {
  const GoalsScreen({super.key});

  @override
  State<GoalsScreen> createState() => _GoalsScreenState();
}

class _GoalsScreenState extends State<GoalsScreen> {
  String _selectedCategory = 'All';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<GoalsProvider>(
        builder: (context, provider, _) {
          final filtered = _selectedCategory == 'All'
              ? provider.goals
              : provider.goals
                  .where((g) => g.category == _selectedCategory)
                  .toList();

          return CustomScrollView(
            slivers: [
              // ── Header ────────────────────────────────────
              SliverAppBar(
                pinned: true,
                backgroundColor: AppColors.primary,
                automaticallyImplyLeading: false,
                expandedHeight: 90,
                flexibleSpace: FlexibleSpaceBar(
                  titlePadding: const EdgeInsets.only(left: 20, bottom: 14),
                  title: const Text(
                    'My Goals',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.add, color: Colors.white),
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const CreateGoalScreen()),
                    ),
                  ),
                ],
              ),

              // ── Filter chips ──────────────────────────────
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: CategoryFilterRow(
                    selected: _selectedCategory,
                    onSelected: (cat) =>
                        setState(() => _selectedCategory = cat),
                  ),
                ),
              ),

              // ── Goals list ────────────────────────────────
              filtered.isEmpty
                  ? SliverFillRemaining(
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text('🎯',
                                style: TextStyle(fontSize: 40)),
                            const SizedBox(height: 12),
                            Text(
                              _selectedCategory == 'All'
                                  ? 'No goals yet!'
                                  : 'No $_selectedCategory goals',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: AppColors.textDark,
                              ),
                            ),
                            const SizedBox(height: 6),
                            const Text(
                              'Tap + to add one',
                              style: TextStyle(
                                  fontSize: 13, color: AppColors.textMuted),
                            ),
                          ],
                        ),
                      ),
                    )
                  : SliverPadding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
                      sliver: SliverList(
                        delegate: SliverChildBuilderDelegate(
                          (context, index) => Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: GoalCard(
                              goal: filtered[index],
                              onMarkDone: () => provider
                                  .markDayComplete(filtered[index].id),
                              onDelete: () =>
                                  provider.deleteGoal(filtered[index].id),
                            ),
                          ),
                          childCount: filtered.length,
                        ),
                      ),
                    ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const CreateGoalScreen()),
        ),
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}