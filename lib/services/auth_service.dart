import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  static FirebaseAuth auth = FirebaseAuth.instance;

  static Future<void> login(String email, String password) async {
    try {
      await auth.signInWithEmailAndPassword(email: email, password: password);
      print(auth.currentUser);
    } on FirebaseAuthException catch (e) {
      throw _handleFirebaseError(e);
    }
  }

  static Exception _handleFirebaseError(FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-email':
        return Exception("Email lu ga valid bro.");
      case 'user-not-found':
        return Exception("Akun ga ketemu bro, coba daftar dulu.");
      case 'wrong-password':
        return Exception("Password lu salah cuy.");
      case 'too-many-requests':
        return Exception("Kebanyakan coba login, santai dulu 1 menit bro.");
      case 'network-request-failed':
        return Exception("Cek koneksi dulu bro, lagi offline tuh.");
      case 'invalid-credential':
        return Exception("Email atau password salah bro.");
      default:
        return Exception("Ada error nih: ${e.message}");
    }
  }

  static Future<void> register(String email, String password) async {
    try {
      await auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw _handleFirebaseError(e);
    }
  }

  static Future<void> logout() async {
    await auth.signOut();
  }
}
