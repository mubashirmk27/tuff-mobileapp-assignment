import 'package:flutter/material.dart';
import 'package:flutter_assignment_/widgets/profile_card.dart';
import '../utils/app_colors.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("Profile"),
        backgroundColor: AppColors.primary,
        leading: Icon(Icons.arrow_back_ios, size: 16),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 40,
              backgroundColor: Colors.grey,
              child: Icon(Icons.person, size: 40),
            ),

            const SizedBox(height: 10),

            const Text(
              "User Name",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: ProfileCard(
                    value: "12",
                    label: "Workouts",
                    icon: Icons.fitness_center,
                  ),
                ),
                const SizedBox(width: 10),

                Expanded(
                  child: ProfileCard(
                    value: "5",
                    label: "Days",
                    icon: Icons.calendar_today,
                  ),
                ),
                const SizedBox(width: 10),

                Expanded(
                  child: ProfileCard(
                    value: "300",
                    label: "Calories",
                    icon: Icons.local_fire_department,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _statCard(String value, String label, IconData icon) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Icon(icon, color: AppColors.primary),
            const SizedBox(height: 5),
            Text(
              value,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(label),
          ],
        ),
      ),
    );
  }
}
