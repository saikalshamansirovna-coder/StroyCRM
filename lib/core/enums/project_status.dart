
import 'package:flutter/material.dart';

enum ProjectStatus {
  planning(
    'Планирование',
    'planning',
    Colors.grey,
    Icons.event_note,
  ),
  active(
    'В работе',
    'active',
    Colors.blue,
    Icons.construction,
  ),
  paused(
    'Приостановлен',
    'paused',
    Colors.orange,
    Icons.pause_circle,
  ),
  completed(
    'Сдан',
    'completed',
    Colors.green,
    Icons.check_circle,
  );

  final String title;
  final String value;
  final Color color;
  final IconData icon;

  const ProjectStatus(
    this.title,
    this.value,
    this.color,
    this.icon,
  );

  static ProjectStatus fromString(String value) {
    return ProjectStatus.values.firstWhere(
      (status) => status.value == value,
      orElse: () => ProjectStatus.planning,
    );
  }
}
