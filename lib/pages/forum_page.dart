import 'package:flutter/material.dart';
import 'package:forum_app/services/notification_service.dart';
import '../services/auth_service.dart';
import '../services/forum_service.dart';
import '../widgets/post_tile.dart'; // >>> INI TAMBAHIN BRO

class ForumPage extends StatefulWidget {
  const ForumPage({super.key});

  @override
  State<ForumPage> createState() => _ForumPageState();
}

class _ForumPageState extends State<ForumPage> {
  final postCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Forum"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: AuthService.logout,
          ),
          IconButton(
            icon: const Icon(Icons.code),
            onPressed: () {
              NotificationService.getFCMToken();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder(
              stream: ForumService.getPostsStream(),
              builder: (context, snapshot) {
                if (!snapshot.hasData ||
                    snapshot.data?.snapshot.value == null) {
                  return const Center(child: Text("No posts yet"));
                }

                final data = Map.from(snapshot.data!.snapshot.value as Map);

                final items = data.entries.map((e) {
                  final value = Map<String, dynamic>.from(e.value);
                  return {"id": e.key, ...value};
                }).toList();

                items.sort((a, b) => b["createdAt"] - a["createdAt"]);

                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final post = items[index];

                    final createdAt = DateTime.fromMillisecondsSinceEpoch(
                      post["createdAt"],
                    ).toLocal();

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: PostTile(
                        email: post["author"] ?? "-",
                        message: post["content"] ?? "",
                        createdAt: createdAt,
                      ),
                    );
                  },
                );
              },
            ),
          ),

          // ===== INPUT AREA =====
          Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: postCtrl,
                    decoration: const InputDecoration(
                      hintText: "Write something…",
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: () async {
                    if (postCtrl.text.isNotEmpty) {
                      await ForumService.createPost(postCtrl.text);
                      postCtrl.clear();
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
