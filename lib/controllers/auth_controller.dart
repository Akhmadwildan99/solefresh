import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';

// Mock user database
const _mockUsers = [
  {
    'id': 'u2',
    'name': 'Budi Santoso',
    'email': 'budi@solefresh.com',
    'password': 'budi1234',
    'avatar_url': null,
    'phone': '+62 821-9876-5432',
  },
  {
    'id': 'u3',
    'name': 'Citra Dewi',
    'email': 'citra@solefresh.com',
    'password': 'citra123',
    'avatar_url': null,
    'phone': '+62 857-1122-3344',
  },
];

const _keyUser = 'session_user';

class AuthController extends ChangeNotifier {
  UserModel? _currentUser;
  bool _isAuthenticated = false;
  bool _isLoading = false;
  String? _error;

  UserModel? get currentUser => _currentUser;
  bool get isAuthenticated => _isAuthenticated;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Dipanggil saat app pertama dibuka untuk restore session
  Future<void> restoreSession() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_keyUser);
    if (raw != null) {
      _currentUser = UserModel.fromJson(jsonDecode(raw) as Map<String, dynamic>);
      _isAuthenticated = true;
      notifyListeners();
    }
  }

  Future<bool> login({required String email, required String password}) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));

    final match = _mockUsers.where(
      (u) => u['email'] == email && u['password'] == password,
    );

    if (match.isNotEmpty) {
      final data = Map<String, dynamic>.from(match.first)..remove('password');
      _currentUser = UserModel.fromJson(data);
      _isAuthenticated = true;

      // Simpan session ke storage
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_keyUser, jsonEncode(data));

      _isLoading = false;
      notifyListeners();
      return true;
    } else {
      _error = 'Email atau password salah.';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyUser);
    _currentUser = null;
    _isAuthenticated = false;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
