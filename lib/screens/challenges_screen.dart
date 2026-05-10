// lib/screens/challenges_screen.dart

import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/challenge_card.dart';

class ChallengesScreen extends StatelessWidget {
  const ChallengesScreen({super.key});

  static const _challenges = [
    {
      'title': '7-Day Focus Sprint',
      'subtitle': 'Stay off distractions for a week',
      'progress': 'Day 4 of 7',
      'color': AppColors.primary,
      'icon': '🧠',
    },
    {
      'title': 'Morning Warrior',
      'subtitle': 'Wake up at 6 AM every day',
      'progress': '5 days done',
      'color': AppColors.orange,
      'icon': '🌅',
    },
    {
      'title': '30-Day Reading',
      'subtitle': 'Read at least 10 pages every day',
      'progress': 'Day 12 of 30',
      'color': AppColors.green,
      'icon': '📚',
    },
    {
      'title': 'No Junk Food Week',
      'subtitle': 'Eat clean for 7 days straight',
      'progress': 'Not started',
      'color': Color(0xFFE84393),
      'icon': '🥗',
    },
    {
      'title': '10K Steps Daily',
      'subtitle': 'Walk 10,000 steps every day',
      'progress': 'Day 2 of 14',
      'color': Color(0xFF2196F3),
      'icon': '🚶',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            automaticallyImplyLeading: false,
            backgroundColor: AppColors.primary,
            expandedHeight: 90,
            flexibleSpace: const FlexibleSpaceBar(
              titlePadding: EdgeInsets.only(left: 20, bottom: 14),
              title: Text(
                'Challenges ⚡',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
              child: Text(
                'ACTIVE',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textMuted,
                  letterSpacing: 0.8,
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final c = _challenges[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: ChallengeCard(
                      title: c['title'] as String,
                      subtitle: c['subtitle'] as String,
                      progress: c['progress'] as String,
                      color: c['color'] as Color,
                    ),
                  );
                },
                childCount: _challenges.length,
              ),
            ),
          ),
        ],
      ),
    );
  }
}