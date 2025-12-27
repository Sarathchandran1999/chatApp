import 'package:get/get.dart';
import '../models/user_model.dart';

class UsersController extends GetxController {
  var users = <UserModel>[].obs;

  void addUser(String name) {
    if (name.trim().isEmpty) return;
    final user = UserModel(name.trim());
    users.add(user);
    Get.snackbar("User added", user.name);
  }
}
