import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';

class ForumService {
  static DatabaseReference ref = FirebaseDatabase.instance.ref("posts");

  static Stream<DatabaseEvent> getPostsStream() {
    return ref.onValue;
  }

  static Future<void> createPost(String content) async {
    final user = FirebaseAuth.instance.currentUser!;
    await ref.push().set({
      "author": user.email,
      "content": content,
      "createdAt": DateTime.now().millisecondsSinceEpoch,
    });
  }
}
