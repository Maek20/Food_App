import 'package:shared_preferences/shared_preferences.dart';

class Savelogin {
  // Save login state
  Future<void> login() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    preferences.setBool("isLogin", true);
  }

  Future<bool> logined() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    return preferences.getBool("isLogin") ?? false;
  }

  static Future<bool> logout() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    return preferences.remove("isLogin");
  }

  // Save user info
  static Future<void> saveUserInfo(
      String name, String email, String? photoUrl,
      {required bool isGoogle}) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    await pref.setString('userName', name);
    await pref.setString('userEmail', email);
    await pref.setString('userPhoto', photoUrl ?? '');
    await pref.setBool('isGoogle', isGoogle); // save Google login flag
  }

  // Check if user logged in via Google
  static Future<bool> isGoogleLogin() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('isGoogle') ?? false;
  }

  // Get user info
  static Future<Map<String, String?>> getUserInfo() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    return {
      'name': pref.getString('userName') ?? 'User',
      'email': pref.getString('userEmail') ?? 'No email',
      'photo': pref.getString('userPhoto'),
    };
  }
}
