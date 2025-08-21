import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  static final FirebaseAuth _auth = FirebaseAuth.instance;

  // Signup with email & password
  static Future<bool> signup(String email, String password) async {
    try {
      await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return true;
    } catch (e) {
      print("Signup error: $e");
      return false;
    }
  }

  // Login with email & password
  static Future<bool> login(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return true;
    } catch (e) {
      print("Login error: $e");
      return false;
    }
  }

  // Logout
  static Future<void> logout() async {
    await _auth.signOut();
  }

  // Get current user
  static User? get currentUser => _auth.currentUser;
}
