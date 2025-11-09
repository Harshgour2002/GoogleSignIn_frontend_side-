import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();

  UserModel? _user;
  bool _isLoading = false;
  String? _error;

  UserModel? get user => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _user != null;

  // Sign in
  Future<bool> signIn() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final user = await _authService.signInWithGoogle();

      if (user != null) {
        _user = user;
        _isLoading = false;
        notifyListeners();
        return true;
      }

      _isLoading = false;
      notifyListeners();
      return false;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Sign out
  Future<void> signOut() async {
    await _authService.signOut();
    _user = null;
    notifyListeners();
  }

  // Check existing session
  Future<void> checkAuth() async {
    _isLoading = true;
    notifyListeners();

    final isSignedIn = await _authService.isSignedIn();

    if (isSignedIn) {
      final isValid = await _authService.verifyToken();

      if (isValid) {
        _user = await _authService.getUserData();
      } else {
        await _authService.signOut();
      }
    }

    _isLoading = false;
    notifyListeners();
  }
}