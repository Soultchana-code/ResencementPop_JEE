import 'package:dio/dio.dart';

class AuthService {
  final Dio dio = Dio();

  Future<String?> login(String username, String password) async {
    try {
      final response = await dio.post(
        'https://api.recensementpop.bf/auth/login',
        data: {'username': username, 'password': password},
      );
      if (response.statusCode == 200) {
        return response.data['token'];
      }
    } catch (e) {
      print('Erreur de connexion : $e');
    }
    return null;
  }
}