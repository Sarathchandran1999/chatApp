import 'package:flutter/material.dart';
import '../models/message_model.dart';
import '../services/dictionary_service.dart';

class MessageBubble extends StatelessWidget {
  final MessageModel msg;
  final String? senderInitial;
  final String? receiverInitial;
  
  const MessageBubble({
    super.key, 
    required this.msg,
    this.senderInitial,
    this.receiverInitial,
  });

  @override
  Widget build(BuildContext context) {
    final color = msg.isSender ? Colors.blue : Colors.grey[300];
    final textColor = msg.isSender ? Colors.white : Colors.black87;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      child: Row(
        mainAxisAlignment: msg.isSender ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!msg.isSender) ...[
            CircleAvatar(
              radius: 16,
              backgroundColor: Colors.green,
              child: Text(
                receiverInitial ?? '?',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: GestureDetector(
              onLongPress: () => _showWordMeaning(context),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  msg.text,
                  style: TextStyle(color: textColor),
                ),
              ),
            ),
          ),
          if (msg.isSender) ...[
            const SizedBox(width: 8),
            CircleAvatar(
              radius: 16,
              backgroundColor: Colors.blue,
              child: Text(
                senderInitial ?? 'U',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  void _showWordMeaning(BuildContext context) async {
    final words = msg.text.split(RegExp(r'\s+'));
    if (words.isEmpty) return;

    final selectedWord = words.firstWhere(
      (word) => word.length > 2,
      orElse: () => words.first,
    ).replaceAll(RegExp(r'[^\w]'), '');

    if (selectedWord.isEmpty) return;

    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Word Meaning',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 20),
            FutureBuilder<Map<String, dynamic>?>(
              future: DictionaryService.getWordMeaning(selectedWord),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const CircularProgressIndicator();
                }
                
                if (snapshot.hasData && snapshot.data != null) {
                  final data = snapshot.data!;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        data['word'] ?? selectedWord,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (data['partOfSpeech'] != null && data['partOfSpeech'].isNotEmpty)
                        Text(
                          '(${data['partOfSpeech']})',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                      const SizedBox(height: 10),
                      Text(
                        data['definition'] ?? 'No definition found',
                        style: const TextStyle(fontSize: 16),
                      ),
                    ],
                  );
                }
                
                return Text(
                  'No definition found for "$selectedWord"',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[600],
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        ),
      ),
    );
  }
}
