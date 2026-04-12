import 'package:flutter/material.dart';

class ChatBubble extends StatelessWidget {
  final String message;
  final bool isCurrentUser;
  const ChatBubble({
    super.key,
    required this.message,
    required this.isCurrentUser,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 25),
      decoration: BoxDecoration(
        color: isCurrentUser ? Colors.purple.shade300 : Colors.grey.shade300,
        borderRadius: BorderRadius.only(
          topLeft: const Radius.circular(24),
          topRight: const Radius.circular(24),
          bottomLeft: isCurrentUser
              ? const Radius.circular(24)
              : const Radius.circular(0),
          bottomRight: isCurrentUser
              ? const Radius.circular(0)
              : const Radius.circular(24),
        ),
      ),
      padding: const EdgeInsets.all(16),
      child: Text(message, style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),),
    );
  }
}
