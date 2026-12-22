
import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: ChatScreen(),
  ));
}

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController controller = TextEditingController();

  final Map<String, String> translations = {
    "Hello, how are you?": "హలో, మీరు ఎలా ఉన్నారు?",
    "I am fine.": "నేను బాగున్నాను.",
    "What are you doing?": "మీరు ఏమి చేస్తున్నారు?",
    "I am studying Flutter.": "నేను ఫ్లట్టర్ చదువుతున్నాను.",
    "See you tomorrow!": "రేపు కలుద్దాం!",
    "Thank you!": "ధన్యవాదాలు!",
    "Good morning!": "శుభోదయం!",
    "Where are you?": "మీరు ఎక్కడ ఉన్నారు?",
  };

  List<Map<String, dynamic>> messages = [
    {"text": "Hello, how are you?", "sent": false},
    {"text": "I am fine.", "sent": true},
    {"text": "What are you doing?", "sent": false},
    {"text": "I am studying Flutter.", "sent": true},
    {"text": "See you tomorrow!", "sent": false},
  ];

  void sendMessage() {
    String msg = controller.text.trim();

    if (msg.isEmpty) return;

    setState(() {
      messages.add({
        "text": msg,
        "sent": true,
        "translated": false,
      });
    });

    controller.clear();
  }

  void translateMessage(int index) {
    setState(() {
      messages[index]["translated"] =
          !(messages[index]["translated"] ?? false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        title: const Row(
          children: [
            CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.person, color: Colors.blue),
            ),
            SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Mini Chat"),
                Text("Online",
                    style: TextStyle(fontSize: 12)),
              ],
            ),
          ],
        ),
      ),

      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                bool sent = messages[index]["sent"];
                String original = messages[index]["text"];
                bool translated =
                    messages[index]["translated"] ?? false;

                String telugu =
                    translations[original] ??
                    "అనువాదం అందుబాటులో లేదు";

                return Align(
                  alignment: sent
                      ? Alignment.centerRight
                      : Alignment.centerLeft,

                  child: Container(
                    constraints:
                        const BoxConstraints(maxWidth: 280),
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    padding: const EdgeInsets.all(12),

                    decoration: BoxDecoration(
                      color: sent
                          ? Colors.blue
                          : Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(16),
                    ),

                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Text(
                          original,
                          style: TextStyle(
                            color: sent
                                ? Colors.white
                                : Colors.black,
                            fontSize: 16,
                          ),
                        ),

                        if (translated) ...[
                          const Divider(color: Colors.grey),
                          Text(
                            telugu,
                            style: TextStyle(
                              color: sent
                                  ? Colors.white
                                  : Colors.black,
                              fontSize: 16,
                            ),
                          ),
                        ],

                        Align(
                          alignment: Alignment.bottomRight,
                          child: TextButton(
                            onPressed: () =>
                                translateMessage(index),
                            child: Text(
                              translated
                                  ? "Show Original"
                                  : "Translate to Telugu",
                              style: TextStyle(
                                color: sent
                                    ? Colors.white
                                    : Colors.blue,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          Container(
            padding: const EdgeInsets.all(10),
            color: Colors.grey.shade100,

            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: InputDecoration(
                      hintText: "Type a message...",
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 8),

                CircleAvatar(
                  backgroundColor: Colors.blue,
                  child: IconButton(
                    onPressed: sendMessage,
                    icon: const Icon(Icons.send,
                        color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

