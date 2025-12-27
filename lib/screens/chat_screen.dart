import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/chat_controller.dart';
import '../models/user_model.dart';
import '../widgets/message_bubble.dart';

class ChatScreen extends StatefulWidget {
  final UserModel user;
  const ChatScreen({super.key, required this.user});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  late final ChatController chatCtrl;

  @override
  void initState() {
    super.initState();
    // Initialize controller with Get.put and a unique tag per user
    chatCtrl = Get.put(ChatController(widget.user), tag: widget.user.name);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Row(
          children: [
            Text(widget.user.name),
          ],
        ),
      ),
      body: Column(
        children: [
          const Divider(
            height: 1,
            color: Colors.grey,
          ),
          Expanded(
            child: Obx(
                  () => ListView.builder(
                itemCount: chatCtrl.messages.length,
                itemBuilder: (_, i) => MessageBubble(
                  msg: chatCtrl.messages[i],
                  senderInitial: 'U',
                  receiverInitial: widget.user.initial,
                ),
              ),
            ),
          ),
          SafeArea(
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: chatCtrl.textCtrl,
                    decoration: const InputDecoration(
                      hintText: 'Message...',
                      contentPadding: EdgeInsets.symmetric(horizontal: 12),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: chatCtrl.sendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
