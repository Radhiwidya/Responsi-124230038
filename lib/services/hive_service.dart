import 'package:hive_flutter/hive_flutter.dart';

class HiveService {
  static const String userBoxName = "userBox";

  static Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox(userBoxName);
  }

  static Future<void> register(String username, String password) async {
    final box = Hive.box(userBoxName);

    await box.put(username, password);
  }

  static bool login(String username, String password) {
    final box = Hive.box(userBoxName);
    final storedPass = box.get(username);

    return storedPass != null && storedPass == password;
  }
}
