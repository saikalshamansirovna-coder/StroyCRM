
import 'package:flutter/material.dart';

enum TaskStatus {
  todo(
    'К выполнению',
    'todo',
    Colors.grey,
    Icons.pending_actions,
  ),
  inProgress(
    'В работе',
    'inProgress',
    Colors.blue,
    Icons.work,
  ),
  review(
    'На проверке',
    'review',
    Colors.orange,
    Icons.rate_review,
  ),
  done(
    'Готово',
    'done',
    Colors.green,
    Icons.check_circle,
  );

  final String title;
  final String value;
  final Color color;
  final IconData icon;

  const TaskStatus(
    this.title,
    this.value,
    this.color,
    this.icon,
  );

  static TaskStatus fromString(String value) {
    return TaskStatus.values.firstWhere(
      (status) => status.value == value,
      orElse: () => TaskStatus.todo,
    );
  }
}
