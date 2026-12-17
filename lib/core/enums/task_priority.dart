
import 'package:flutter/material.dart';

enum TaskPriority {
  low(
    'Низкий',
    'low',
    Colors.green,
    Icons.arrow_downward,
  ),
  medium(
    'Средний',
    'medium',
    Colors.blue,
    Icons.remove,
  ),
  high(
    'Высокий',
    'high',
    Colors.orange,
    Icons.arrow_upward,
  ),
  urgent(
    'Срочный',
    'urgent',
    Colors.red,
    Icons.priority_high,
  );

  final String title;
  final String value;
  final Color color;
  final IconData icon;

  const TaskPriority(
    this.title,
    this.value,
    this.color,
    this.icon,
  );

  static TaskPriority fromString(String value) {
    return TaskPriority.values.firstWhere(
      (priority) => priority.value == value,
      orElse: () => TaskPriority.medium,
    );
  }
}
