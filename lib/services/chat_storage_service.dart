import 'package:get/get.dart';
import '../models/message_model.dart';
import '../models/user_model.dart';

class ChatStorageService extends GetxService {
  static ChatStorageService get instance => Get.find();
  
  final Map<String, List<MessageModel>> _chatHistory = {};

  List<MessageModel> getMessages(UserModel user) {
    return _chatHistory[user.name] ?? [];
  }

  void addMessage(UserModel user, MessageModel message) {
    if (!_chatHistory.containsKey(user.name)) {
      _chatHistory[user.name] = [];
    }
    _chatHistory[user.name]!.add(message);
  }

  void addMessages(UserModel user, List<MessageModel> messages) {
    if (!_chatHistory.containsKey(user.name)) {
      _chatHistory[user.name] = [];
    }
    _chatHistory[user.name]!.addAll(messages);
  }

  bool hasChat(UserModel user) {
    return _chatHistory.containsKey(user.name) && _chatHistory[user.name]!.isNotEmpty;
  }
}
