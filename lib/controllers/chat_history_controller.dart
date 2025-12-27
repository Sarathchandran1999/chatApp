import 'package:get/get.dart';
import '../models/chat_history_model.dart';
import '../models/user_model.dart';

class ChatHistoryController extends GetxController {
  var chatHistory = <ChatHistoryModel>[].obs;

  void addChatMessage(UserModel user, String message) {
    final existingIndex = chatHistory.indexWhere((chat) => chat.user.name == user.name);
    
    if (existingIndex != -1) {
      chatHistory[existingIndex] = ChatHistoryModel(
        user: user,
        lastMessage: message,
        lastMessageTime: DateTime.now(),
        unreadCount: chatHistory[existingIndex].unreadCount,
      );
    } else {
      chatHistory.add(ChatHistoryModel(
        user: user,
        lastMessage: message,
        lastMessageTime: DateTime.now(),
      ));
    }
    
    chatHistory.sort((a, b) => b.lastMessageTime.compareTo(a.lastMessageTime));
  }
}
