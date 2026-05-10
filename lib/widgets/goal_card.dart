// lib/widgets/goal_card.dart

import 'package:flutter/material.dart';
import '../models/goal.dart';
import '../theme/app_theme.dart';

class GoalCard extends StatelessWidget {
  final Goal goal;
  final VoidCallback onMarkDone;
  final VoidCallback onDelete;

  const GoalCard({
    super.key,
    required this.goal,
    required this.onMarkDone,
    required this.onDelete,
  });

  Color get _tagColor {
    switch (goal.category) {
      case 'Fitness':
        return AppColors.orange;
      case 'Mindset':
        return AppColors.green;
      default:
        return AppColors.primary;
    }
  }

  Color get _tagBg {
    switch (goal.category) {
      case 'Fitness':
        return AppColors.orangeLight;
      case 'Mindset':
        return AppColors.greenLight;
      default:
        return AppColors.primaryLight;
    }
  }

  Color get _progressColor {
    switch (goal.category) {
      case 'Fitness':
        return AppColors.orange;
      case 'Mindset':
        return AppColors.green;
      default:
        return AppColors.primary;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  goal.title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textDark,
                  ),
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: _tagBg,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  goal.category,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    color: _tagColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            '${goal.daysLeft} day${goal.daysLeft != 1 ? 's' : ''} left',
            style: const TextStyle(fontSize: 11, color: AppColors.textLight),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: goal.progress,
                    backgroundColor: AppColors.primaryLight,
                    color: _progressColor,
                    minHeight: 5,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '${(goal.progress * 100).round()}%',
                style: const TextStyle(
                    fontSize: 10,
                    color: AppColors.textMuted,
                    fontWeight: FontWeight.w500),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: goal.daysLeft > 0 ? onMarkDone : null,
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: _progressColor),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    padding: const EdgeInsets.symmetric(vertical: 7),
                  ),
                  child: Text(
                    goal.daysLeft > 0 ? 'Mark today done' : 'Completed!',
                    style: TextStyle(fontSize: 12, color: _progressColor),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                onPressed: () => _confirmDelete(context),
                icon: const Icon(Icons.delete_outline, size: 18),
                color: AppColors.textLight,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _confirmDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete goal?'),
        content: Text('Are you sure you want to delete "${goal.title}"?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              onDelete();
            },
            child: const Text('Delete',
                style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}