import 'package:flutter/material.dart';
import 'package:flutter_assignment_/screens/details_screen.dart';
import 'package:flutter_assignment_/screens/profile_screen.dart';
import '../utils/app_colors.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List items = [
      {
        "title": "Workout 1",
        "desc": "Full body training",
        "icon": Icons.directions_run,
      },
      {
        "title": "Workout 2",
        "desc": "Abs focus",
        "icon": Icons.sports_gymnastics,
      },
      {
        "title": "Workout 3",
        "desc": "Strength training",
        "icon": Icons.fitness_center,
      },
      {"title": "Workout 4", "desc": "Cardio session", "icon": Icons.favorite},
      {
        "title": "Workout 5",
        "desc": "Yoga & flexibility",
        "icon": Icons.self_improvement,
      },
      {"title": "Workout 6", "desc": "HIIT training", "icon": Icons.flash_on},
    ];
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("Home"),
        backgroundColor: AppColors.primary,
        leading: Icon(Icons.arrow_back_ios, size: 16),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.person),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ProfileScreen()),
          );
        },
      ),

      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: items.length,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          return ListTile(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetailScreen(data: items[index]),
                ),
              );
            },

            leading: CircleAvatar(
              backgroundColor: AppColors.primary,
              child: Icon(items[index]["icon"], color: Colors.black),
            ),

            title: Text(
              items[index]["title"],
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),

            subtitle: Text(items[index]["desc"]),

            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          );
        },
      ),
    );
  }
}
