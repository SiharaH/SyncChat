import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:syncchat/themes/theme_provider.dart';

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
    // light vs dark mode
    bool isDarkMode = Provider.of<ThemeProvider>(context, listen: false).isDarkMode;
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 25),
      decoration: BoxDecoration(
        color: isCurrentUser ? Colors.purple.shade300 : (isDarkMode ? Colors.grey.shade800 : Colors.grey.shade200),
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
