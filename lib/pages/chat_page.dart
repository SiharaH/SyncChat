import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:syncchat/components/chat_bubble.dart';
import 'package:syncchat/components/my_textfield.dart';
import 'package:syncchat/services/auth/auth_service.dart';
import 'package:syncchat/services/chat/chat_service.dart';

class ChatPage extends StatelessWidget {
  final String receiverEmail;
  final String receiverId;

  ChatPage({super.key, required this.receiverEmail, required this.receiverId});

  //text conroller
  final TextEditingController _messageController = TextEditingController();

  //chat & auth services
  final ChatService chatService = ChatService();
  final AuthService authService = AuthService();

  //send message
  void sendMessage() async {
    if (_messageController.text.isNotEmpty) {
      //send the message
      await chatService.sendMessage(receiverId, _messageController.text);
    }

    //clear text field
    _messageController.clear();

    // //send message using chat service
    // chatService.sendMessage(
    //   receiverId: receiverId,
    //   message: messageText,
    // );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        title: Text(receiverEmail),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.grey,
        elevation: 0,),
      body: Column(
        children: [
          //display all messages
          Expanded(child: _buildMessagesList()),

          //user input
          _builduserInput(),
        ],
      ),
    );
  }

  // build message list
  Widget _buildMessagesList() {
    String senderId = authService.getCurrentUser()!.uid;
    return StreamBuilder(
      stream: chatService.getMessages(receiverId, senderId),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const Text("Error loading messages");
        }

        //loading
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Text("Loading messages...");
        }

        //return list view
        return ListView(
          children: snapshot.data!.docs
              .map((doc) => _buildMessageItem(doc))
              .toList(),
        );
      },
    );
  }

  Widget _buildMessageItem(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

    //is current user 
    bool isCurrentUser = data['senderId'] == authService.getCurrentUser()!.uid;

    //align message to the right if sender is current user else left
    var alignment = isCurrentUser ? Alignment.centerRight : Alignment.centerLeft;

    return Container(
      alignment: alignment,
      child: Column(
        crossAxisAlignment: isCurrentUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          ChatBubble(
            message: data['message'],
            isCurrentUser: isCurrentUser,
          ),
        ],
      ),
    );
  }

  //build message input field
  Widget _builduserInput() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 50.0),
      child: Row(
        children: [
          Expanded(
            child: MyTextField(
              controller: _messageController,
              hintText: "Enter a message...",
            ),
          ),

          //send button
          Container(
            decoration: BoxDecoration(
              color: Colors.purpleAccent,
              shape: BoxShape.circle,
            ),
            margin: const EdgeInsets.only(right: 25),
            child: IconButton(icon: const Icon(Icons.send), onPressed: sendMessage, color: Colors.white,),
          ),
        ],
      ),
    );
  }
}
