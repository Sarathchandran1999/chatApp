class UserModel {
  final String name;
  UserModel(this.name);

  String get initial => name.isNotEmpty ? name[0].toUpperCase() : '?';
}
