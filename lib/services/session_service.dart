import 'package:shared_preferences/shared_preferences.dart';

/// Wrapper sederhana untuk SharedPreferences (Local Storage),
/// dipakai oleh Splash Screen untuk menentukan halaman tujuan
/// (apakah user masih punya sesi login aktif atau tidak).
class SessionService {
  static const _keyIsLoggedIn = 'isLoggedIn';
  static const _keyUid = 'uid';

  static Future<void> saveSession(String uid) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyIsLoggedIn, true);
    await prefs.setString(_keyUid, uid);
  }

  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyIsLoggedIn) ?? false;
  }

  static Future<String?> getUid() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUid);
  }

  static Future<void> clearSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyIsLoggedIn);
    await prefs.remove(_keyUid);
  }
}
