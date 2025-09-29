import 'dart:convert';

class AppSettings {
  final bool notificationsEnabled;

  AppSettings({required this.notificationsEnabled});

  factory AppSettings.fromJson(Map<String, dynamic> json) {
    return AppSettings(notificationsEnabled: json['notificationsEnabled']);
  }

  Map<String, dynamic> toJson() {
    return {
      'notificationsEnabled': notificationsEnabled,
    };
  }

  static AppSettings defaultSettings() =>
      AppSettings(notificationsEnabled: true);

  static String encode(AppSettings settings) =>
      json.encode(settings.toJson());

  static AppSettings decode(String source) =>
      AppSettings.fromJson(json.decode(source));
}
