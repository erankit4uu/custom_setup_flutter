import 'package:hive_flutter/hive_flutter.dart';

class HiveBoxes {
  static const String appSettings = 'app_settings';
  static const String userCache = 'user_cache';

  static Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox(appSettings);
    await Hive.openBox(userCache);
  }
}