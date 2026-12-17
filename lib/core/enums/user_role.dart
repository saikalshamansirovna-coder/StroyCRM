
enum UserRole {
  director('Руководитель', 'director'),
  foreman('Прораб', 'foreman'),
  supplier('Снабженец', 'supplier'),
  worker('Рабочий', 'worker');

  final String title;
  final String value;

  const UserRole(this.title, this.value);

  static UserRole fromString(String value) {
    return UserRole.values.firstWhere(
      (role) => role.value == value,
      orElse: () => UserRole.worker,
    );
  }
}
