import 'package:shared_preferences/shared_preferences.dart';

class PrefsManager{
  static Future<void> saveEntering() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setBool("isFirst", true);
  }


  static Future<bool> checkEntering() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool("isFirst")?? false;
  }
}

