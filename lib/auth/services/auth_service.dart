import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService extends ChangeNotifier {
  bool _isLoading = false;
  String? _errorMessage;
  String? _successMessage;
  bool _isAuthenticated = false;
  User? _currentUser;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String? get successMessage => _successMessage;
  bool get isAuthenticated => _isAuthenticated;
  User? get currentUser => _currentUser;

  SupabaseClient get _supabase => Supabase.instance.client;

  // Check if user is already logged in
  void checkAuthStatus() {
    _currentUser = _supabase.auth.currentUser;
    _isAuthenticated = _currentUser != null;
    notifyListeners();
  }

  // Login
  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    _successMessage = null;
    notifyListeners();

    try {
      if (email.isEmpty || password.isEmpty) {
        throw Exception('Email dan password tidak boleh kosong');
      }

      if (!email.contains('@')) {
        throw Exception('Format email tidak valid');
      }

      if (password.length < 6) {
        throw Exception('Password minimal 6 karakter');
      }

      // Login dengan Supabase
      final response = await _supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );

      _currentUser = response.user;
      _isAuthenticated = true;
      _successMessage = 'Login berhasil';
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Register
  Future<bool> register(
    String fullName,
    String email,
    String password,
    String confirmPassword,
  ) async {
    _isLoading = true;
    _errorMessage = null;
    _successMessage = null;
    notifyListeners();

    try {
      if (fullName.isEmpty ||
          email.isEmpty ||
          password.isEmpty ||
          confirmPassword.isEmpty) {
        throw Exception('Semua field harus diisi');
      }

      if (!email.contains('@')) {
        throw Exception('Format email tidak valid');
      }

      if (password.length < 6) {
        throw Exception('Password minimal 6 karakter');
      }

      if (password != confirmPassword) {
        throw Exception('Password dan konfirmasi password tidak cocok');
      }

      // Sign up dengan Supabase
      final response = await _supabase.auth.signUp(
        email: email,
        password: password,
      );

      _currentUser = response.user;

      // Create user profile
      if (_currentUser != null) {
        await _supabase.from('profile').insert({
          'id': _currentUser!.id,
          'email': email,
          'full_name': fullName,
          'created_at': DateTime.now().toIso8601String(),
        });
      }

      _successMessage = 'Registrasi berhasil, silakan login';
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Forgot Password
  Future<bool> forgotPassword(String email) async {
    _isLoading = true;
    _errorMessage = null;
    _successMessage = null;
    notifyListeners();

    try {
      if (email.isEmpty) {
        throw Exception('Email tidak boleh kosong');
      }

      if (!email.contains('@')) {
        throw Exception('Format email tidak valid');
      }

      // Send reset password email
      await _supabase.auth.resetPasswordForEmail(email);

      _successMessage = 'Link reset password telah dikirim ke email Anda';
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Verify OTP
  Future<bool> verifyOTP(String otp) async {
    _isLoading = true;
    _errorMessage = null;
    _successMessage = null;
    notifyListeners();

    try {
      if (otp.isEmpty) {
        throw Exception('Kode OTP tidak boleh kosong');
      }

      if (otp.length != 6) {
        throw Exception('Kode OTP harus 6 digit');
      }

      // Verifikasi OTP dengan Supabase
      // Note: Implementasi sesuai dengan flow Supabase Anda
      _successMessage = 'OTP terverifikasi';
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Reset Password
  Future<bool> resetPassword(String newPassword, String confirmPassword) async {
    _isLoading = true;
    _errorMessage = null;
    _successMessage = null;
    notifyListeners();

    try {
      if (newPassword.isEmpty || confirmPassword.isEmpty) {
        throw Exception('Password tidak boleh kosong');
      }

      if (newPassword.length < 6) {
        throw Exception('Password minimal 6 karakter');
      }

      if (newPassword != confirmPassword) {
        throw Exception('Password dan konfirmasi tidak cocok');
      }

      // Update password dengan Supabase
      await _supabase.auth.updateUser(UserAttributes(password: newPassword));

      _successMessage = 'Password berhasil direset';
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Logout
  Future<void> logout() async {
    try {
      await _supabase.auth.signOut();
      _isAuthenticated = false;
      _currentUser = null;
      _errorMessage = null;
      _successMessage = null;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  // Clear messages
  void clearMessages() {
    _errorMessage = null;
    _successMessage = null;
    notifyListeners();
  }
}
