
import 'package:flutter/material.dart';
import 'package:flutter_assignment_/utils/app_colors.dart';

class StatItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const StatItem({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: AppColors.primary),
        const SizedBox(height: 5),
        Text(label),
      ],
    );
  }
}