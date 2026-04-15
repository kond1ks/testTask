import 'package:shared_preferences/shared_preferences.dart';

class AppStorage {
  static const String _isSubscribedKey = 'is_subscribed';

  static Future<bool> isSubscribed() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_isSubscribedKey) ?? false;
  }

  static Future<void> setSubscribed(bool value) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_isSubscribedKey, value);
  }
}
