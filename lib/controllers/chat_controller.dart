import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/message_model.dart';
import '../models/user_model.dart';
import '../services/api_service.dart';
import '../services/chat_storage_service.dart';
import 'chat_history_controller.dart';

class ChatController extends GetxController {
  final UserModel user;
  var messages = <MessageModel>[].obs;
  final textCtrl = TextEditingController();
  final chatHistoryCtrl = Get.find<ChatHistoryController>();
  final chatStorage = ChatStorageService.instance;

  ChatController(this.user);

  @override
  void onInit() {
    super.onInit();
    _initializeChat();
  }

  void _initializeChat() {

    if (chatStorage.hasChat(user)) {
      messages.addAll(chatStorage.getMessages(user));
    }
  }

  void sendMessage() async {
    if (textCtrl.text.isEmpty) return;

    final messageText = textCtrl.text;
    final senderMessage = MessageModel(
      text: messageText,
      isSender: true,
    );
    
    messages.add(senderMessage);
    textCtrl.clear();

    ChatStorageService.instance.addMessage(user, senderMessage);

    try {
      final chatHistoryCtrl = Get.find<ChatHistoryController>();
      chatHistoryCtrl.addChatMessage(user, messageText);
    } catch (e) {
    print(e);
    }

    final reply = await ApiService.fetchReply();
    final receiverMessage = MessageModel(text: reply, isSender: false);
    print("reciever message==============>${receiverMessage}");
    messages.add(receiverMessage);
    
    ChatStorageService.instance.addMessage(user, receiverMessage);
    
    try {

      chatHistoryCtrl.addChatMessage(user, reply);
    } catch (e) {
      print(e);
    }
  }
}
