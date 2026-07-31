import 'package:bloc_practice/api/auth_service.dart';

class AuthRepository {
  final AuthService apiService;

  AuthRepository(this.apiService);

  Future<String> login(String username, String password) async {
    final data = await apiService.login(
      username: username,
      password: password,
    );

    final token = data['accessToken'];

    if (token == null) {
      throw Exception("Token not found in response");
    }

    return token;
  }}