import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import '../models/medicine.dart';

class NotificationService {
  static final _notifications = FlutterLocalNotificationsPlugin();

  static Future init() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const settings = InitializationSettings(android: android);
    await _notifications.initialize(settings);
  }

  static Future showExpiryNotification(Medicine medicine) async {
    final androidDetails = const AndroidNotificationDetails(
      'medicines_channel',
      'Medicines',
      importance: Importance.max,
      priority: Priority.high,
    );
    final details = NotificationDetails(android: androidDetails);

    await _notifications.show(
      medicine.id.hashCode,
      "Expiry Alert",
      "${medicine.name} will expire soon!",
      details,
    );
  }
}
