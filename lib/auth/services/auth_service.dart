import 'package:flutter/foundation.dart';

class AuthService extends ChangeNotifier {
  bool _isLoading = false;
  String? _errorMessage;
  String? _successMessage;
  bool _isAuthenticated = false;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String? get successMessage => _successMessage;
  bool get isAuthenticated => _isAuthenticated;

  // Login
  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    _successMessage = null;
    notifyListeners();

    try {
      // Simulasi API call
      await Future.delayed(const Duration(seconds: 2));

      if (email.isEmpty || password.isEmpty) {
        throw Exception('Email dan password tidak boleh kosong');
      }

      if (!email.contains('@')) {
        throw Exception('Format email tidak valid');
      }

      if (password.length < 6) {
        throw Exception('Password minimal 6 karakter');
      }

      // Simulasi login berhasil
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
      // Simulasi API call
      await Future.delayed(const Duration(seconds: 2));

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

      // Simulasi register berhasil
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
      // Simulasi API call
      await Future.delayed(const Duration(seconds: 2));

      if (email.isEmpty) {
        throw Exception('Email tidak boleh kosong');
      }

      if (!email.contains('@')) {
        throw Exception('Format email tidak valid');
      }

      // Simulasi email terkirim
      _successMessage = 'Kode OTP telah dikirim ke email Anda';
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
      // Simulasi API call
      await Future.delayed(const Duration(seconds: 2));

      if (otp.isEmpty) {
        throw Exception('Kode OTP tidak boleh kosong');
      }

      if (otp.length != 6) {
        throw Exception('Kode OTP harus 6 digit');
      }

      // Simulasi verifikasi berhasil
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
      // Simulasi API call
      await Future.delayed(const Duration(seconds: 2));

      if (newPassword.isEmpty || confirmPassword.isEmpty) {
        throw Exception('Password tidak boleh kosong');
      }

      if (newPassword.length < 6) {
        throw Exception('Password minimal 6 karakter');
      }

      if (newPassword != confirmPassword) {
        throw Exception('Password dan konfirmasi tidak cocok');
      }

      // Simulasi reset berhasil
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
  void logout() {
    _isAuthenticated = false;
    _errorMessage = null;
    _successMessage = null;
    notifyListeners();
  }

  // Clear messages
  void clearMessages() {
    _errorMessage = null;
    _successMessage = null;
    notifyListeners();
  }
}
