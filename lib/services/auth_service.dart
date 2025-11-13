// lib/services/auth_service.dart

import 'package:parse_server_sdk_flutter/parse_server_sdk_flutter.dart';

class AuthService {
  /// Registers a new user in Back4App
  Future<ParseResponse> signUp(
    String username,
    String password,
    String email,
  ) async {
    final user = ParseUser(username, password, email);
    final response = await user.signUp();
    return response;
  }

  /// Logs in an existing user
  Future<ParseResponse> login(String username, String password) async {
    final user = ParseUser(username, password, null);
    final response = await user.login();
    return response;
  }

  /// Logs out the currently logged-in user
  Future<ParseResponse> logout() async {
    final user = await ParseUser.currentUser() as ParseUser?;
    if (user != null) {
      final response = await user.logout();
      return response;
    } else {
      // Return a failed ParseResponse instead of null
      final error = ParseError(
        code: -1,
        message: 'No user is currently logged in.',
      );
      return ParseResponse()
        ..error = error
        ..statusCode = 400; // optional custom status
    }
  }

  /// Returns the currently logged-in user (if any)
  Future<ParseUser?> getCurrentUser() async {
    final user = await ParseUser.currentUser() as ParseUser?;
    return user;
  }
}
