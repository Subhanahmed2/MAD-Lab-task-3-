import 'package:flutter/material.dart';

class MoodIcons {
  final String title;
  final Color color;
  final double rotation;
  final IconData icon;

  const MoodIcons({
    required this.title,
    required this.color,
    required this.rotation,
    required this.icon,
  });
}

/// List of predefined mood icons
const List<MoodIcons> moodIconsList = [
  MoodIcons(
    title: 'Very Satisfied',
    color: Colors.amber,
    rotation: 0.4,
    icon: Icons.sentiment_very_satisfied,
  ),
  MoodIcons(
    title: 'Satisfied',
    color: Colors.green,
    rotation: 0.2,
    icon: Icons.sentiment_satisfied,
  ),
  MoodIcons(
    title: 'Neutral',
    color: Colors.grey,
    rotation: 0.0,
    icon: Icons.sentiment_neutral,
  ),
  MoodIcons(
    title: 'Dissatisfied',
    color: Colors.cyan,
    rotation: -0.2,
    icon: Icons.sentiment_dissatisfied,
  ),
  MoodIcons(
    title: 'Very Dissatisfied',
    color: Colors.red,
    rotation: -0.4,
    icon: Icons.sentiment_very_dissatisfied,
  ),
];

/// Helper methods to get mood properties
IconData getMoodIcon(String mood) =>
    moodIconsList.firstWhere((m) => m.title == mood, orElse: () => moodIconsList[2]).icon;

Color getMoodColor(String mood) =>
    moodIconsList.firstWhere((m) => m.title == mood, orElse: () => moodIconsList[2]).color;

double getMoodRotation(String mood) =>
    moodIconsList.firstWhere((m) => m.title == mood, orElse: () => moodIconsList[2]).rotation;

List<MoodIcons> getMoodIconsList() => moodIconsList;
