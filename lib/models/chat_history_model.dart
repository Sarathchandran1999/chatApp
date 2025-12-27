import 'user_model.dart';

class ChatHistoryModel {
  final UserModel user;
  final String lastMessage;
  final DateTime lastMessageTime;
  final int unreadCount;

  ChatHistoryModel({
    required this.user,
    required this.lastMessage,
    required this.lastMessageTime,
    this.unreadCount = 0,
  });

  String get timeAgo {
    final now = DateTime.now();
    final difference = now.difference(lastMessageTime);

    if (difference.inMinutes < 1) {
      return "Just now";
    } else if (difference.inMinutes < 60) {
      return "${difference.inMinutes} min ago";
    } else if (difference.inHours < 24) {
      return "${difference.inHours} hour${difference.inHours > 1 ? 's' : ''} ago";
    } else if (difference.inDays == 1) {
      return "Yesterday";
    } else if (difference.inDays < 7) {
      return "${difference.inDays} days ago";
    } else {
      return "${lastMessageTime.day}/${lastMessageTime.month}/${lastMessageTime.year}";
    }
  }
}

