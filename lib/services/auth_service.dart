import 'storage_service.dart';

// Mock user class
class User {
  final String uid;
  final String email;

  User({required this.uid, required this.email});
}

class AuthService {
  // Singleton pattern
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  User? _currentUser;

  // Get current user
  User? get currentUser => _currentUser;

  // Sign in with email and password
  Future<User> signInWithEmailAndPassword(String email, String password) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    
    // Simple validation
    if (email == "test@example.com" && password == "password") {
      _currentUser = User(uid: '123', email: email);
      await StorageService().saveEmail(email);
      return _currentUser!;
    }
    throw Exception('Invalid email or password');
  }

  // Reset password
  Future<void> resetPassword(String email) async {
    await Future.delayed(const Duration(seconds: 1));
    if (email != "test@example.com") {
      throw Exception('Email not found');
    }
    // In a real app, this would send a reset password email
    print('Reset password email sent to $email');
  }

  // Register with email and password
  Future<User> registerWithEmailAndPassword(String email, String password) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    
    _currentUser = User(uid: DateTime.now().millisecondsSinceEpoch.toString(), email: email);
    return _currentUser!;
  }

  // Sign out
  Future<void> signOut() async {
    _currentUser = null;
  }

  // Password reset
  Future<void> sendPasswordResetEmail(String email) async {
    await Future.delayed(const Duration(seconds: 1));
    // In a real app, this would send an email
    print('Password reset email sent to $email');
  }
}