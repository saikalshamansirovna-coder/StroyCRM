
import 'package:flutter/material.dart';

enum RequestStatus {
  pending('Ожидает согласования', 'pending', Colors.orange, Icons.hourglass_empty),
  approved('Одобрена', 'approved', Colors.green, Icons.check_circle),
  rejected('Отклонена', 'rejected', Colors.red, Icons.cancel),
  delivered('Доставлена', 'delivered', Colors.blue, Icons.local_shipping);

  final String title;
  final String value;
  final Color color;
  final IconData icon;

  const RequestStatus(
    this.title,
    this.value,
    this.color,
    this.icon,
  );

  static RequestStatus fromString(String value) {
    return RequestStatus.values.firstWhere(
      (status) => status.value == value,
      orElse: () => RequestStatus.pending,
    );
  }
}
