
import 'package:flutter/material.dart';

enum ExpenseCategory {
  materials('Материалы', 'materials', Icons.inventory),
  salary('Зарплата', 'salary', Icons.people),
  equipment('Техника', 'equipment', Icons.build),
  transport('Транспорт', 'transport', Icons.local_shipping),
  other('Прочее', 'other', Icons.more_horiz);

  final String title;
  final String value;
  final IconData icon;

  const ExpenseCategory(
    this.title,
    this.value,
    this.icon,
  );

  static ExpenseCategory fromString(String value) {
    return ExpenseCategory.values.firstWhere(
      (category) => category.value == value,
      orElse: () => ExpenseCategory.other,
    );
  }
}
