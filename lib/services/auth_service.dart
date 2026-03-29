import 'package:recepies_app/models/user.dart';
import 'package:recepies_app/services/http_service.dart';

class AuthService {
  static final AuthService _singleton = AuthService._internal();

  final _httpService = HTTPService();
  //optional
  User? user;

  factory AuthService() {
    return _singleton;
  }

  //Konstruktor
  AuthService._internal();

  Future<bool> login(String username, String password) async {
    try {
      var response = await _httpService.post("/user/login", {
        "username": username,
        "password": password,
      });
      // Logs in user and sets bearer token for HTTPService
      if (response?.statusCode == 200 && response?.data != null) {        
        user = User.fromJson(response!.data);
        HTTPService().setup(bearerToken: user!.accessToken);
        return true;
      }
    } catch (e) {
      print(e);
    }
    return false;
  }
}
