class ChatMessage {
  final String id;
  final String senderId;
  final String text;
  final String timestamp;
  final bool isInvite;

  const ChatMessage({
    required this.id,
    required this.senderId,
    required this.text,
    required this.timestamp,
    this.isInvite = false,
  });
}

class ChatThread {
  final String athleteId;
  final List<ChatMessage> messages;

  ChatThread({
    required this.athleteId,
    required this.messages,
  });

  ChatMessage? get lastMessage => messages.isNotEmpty ? messages.last : null;
}
