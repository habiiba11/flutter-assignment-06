import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const ChatScreen(),
    );
  }
}

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF181818),
      appBar: AppBar(
        backgroundColor: const Color(0xFF168C4B),
        leading: const Icon(Icons.arrow_back, color: Colors.white),
        titleSpacing: 0,
        title: const Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: Colors.white,
              child: Icon(Icons.person, color: Color(0xFF168C4B)),
            ),
            SizedBox(width: 10),
            Text(
              'John Safwat',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ],
        ),
        actions: const [
          Icon(Icons.call_outlined, color: Colors.white),
          SizedBox(width: 16),
          Icon(Icons.videocam_outlined, color: Colors.white),
          SizedBox(width: 16),
          Icon(Icons.more_vert, color: Colors.white),
          SizedBox(width: 8),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: ListView(
          children: const [
            SizedBox(height: 12),
            Bubble(text: 'Hello !', incoming: true),
            Bubble(text: 'Hello !', incoming: false),
            Bubble(
              text:
                  'Hey! Have you ever thought about how random moments can sometimes turn into the best memories? It\'s like the universe loves to surprise us when we least expect it!',
              incoming: true,
            ),
            Bubble(text: '', incoming: true, isImage: true),
            Bubble(text: 'what a Great Content Tp learn Flutter', incoming: false),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Type a Message ...',
                  hintStyle: const TextStyle(color: Colors.white, fontSize: 12),
                  prefixIcon: const Icon(Icons.camera_alt_outlined, color: Colors.white),
                  suffixIcon: const Icon(Icons.send_outlined, color: Colors.white),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: const BorderSide(color: Color(0xFF168C4B)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: const BorderSide(color: Color(0xFF168C4B)),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF168C4B),
                shape: const CircleBorder(),
                padding: const EdgeInsets.all(14),
              ),
              child: const Icon(Icons.mic, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}

class Bubble extends StatelessWidget {
  final String text;
  final bool incoming;
  final bool isImage;

  const Bubble({
    super.key,
    required this.text,
    required this.incoming,
    this.isImage = false,
  });

  @override
  Widget build(BuildContext context) {
    Widget content;
    if (isImage) {
      content = Container(
        width: 260,
        height: 200,
        decoration: BoxDecoration(
          color: Colors.black26,
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Icon(Icons.image, size: 60, color: Colors.white54),
      );
    } else {
      content = Text(text, style: const TextStyle(color: Colors.white, fontSize: 16));
    }

    return Align(
      alignment: incoming ? Alignment.centerLeft : Alignment.centerRight,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.all(12),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        decoration: BoxDecoration(
          color: incoming ? const Color(0xFF168C4B) : const Color(0xFF232D36),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(incoming ? 0 : 16),
            topRight: Radius.circular(incoming ? 16 : 0),
            bottomLeft: const Radius.circular(16),
            bottomRight: const Radius.circular(16),
          ),
        ),
        child: content,
      ),
    );
  }
}
