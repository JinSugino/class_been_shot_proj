import '../models/login_user.dart';
import '../services/dio.dart';
import '../models/signup_user.dart';

class AccountService {
  static const _protocol =
      String.fromEnvironment('PROTOCOL', defaultValue: 'http');
  static const _domain =
      String.fromEnvironment('DOMAIN', defaultValue: 'localhost:8000'); // ← localhost から 10.0.2.2 に変更
  static String baseUrl = '$_protocol://$_domain/api/auth';

  Future<void> signup({
    required SignupUser signupUser,
  }) async {
    final dioClient = DioClient();
    final url = '$baseUrl/users/';
    await dioClient.unauthDio.post(
      url,
      data: signupUser.toJson(),
    );
  }

  Future<void> login({
    required LoginUser loginUser,
  }) async {
    final dioClient = DioClient();
    final url = '$baseUrl/token/';

    await dioClient.unauthDio.post(
      url,
      data: loginUser.toJson(),
    );
  }
}