import 'package:flutter/material.dart';
import 'package:flutter_assignment_/widgets/state_item.dart';
import '../utils/app_colors.dart';

class DetailScreen extends StatelessWidget {
  final Map data;
  const DetailScreen({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(data["title"]),
        backgroundColor: AppColors.primary,
        leading: Icon(Icons.arrow_back_ios, size: 16),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// TITLE
                Text(
                  data["title"],
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                /// DESCRIPTION
                Text(data["desc"], style: const TextStyle(color: Colors.grey)),

                const SizedBox(height: 20),

                /// STATS ROW
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    StatItem(
                      icon: Icons.local_fire_department,
                      label: "250 kcal",
                    ),
                    StatItem(icon: Icons.timer, label: "30 min"),
                    StatItem(icon: Icons.fitness_center, label: "Medium"),
                  ],
                ),

                const SizedBox(height: 30),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(
                    child: Text(
                      "Start Workout",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
