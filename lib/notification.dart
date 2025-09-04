import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  //instance plugin
  final FlutterLocalNotificationsPlugin notificationPlugin =
      FlutterLocalNotificationsPlugin();
  //initialize the setting
  Future<void> initialize() async {
    //get android setting
    AndroidInitializationSettings androidInitializationSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    //set android setting
    InitializationSettings initializationSettings = InitializationSettings(
      android: androidInitializationSettings,
    );
    //set notification plugin
    await notificationPlugin.initialize(initializationSettings);
  }

  //show the notification
  Future<void> showNotification({
    required int id,
    required String title,
    required String body,
  }) async {
    AndroidNotificationDetails androidNotificationDetails =
        AndroidNotificationDetails(
          "1122",
          "Event Alert",
          channelDescription: 'Notifications for upcoming campus events',
          importance: Importance.max,
          priority: Priority.high,
        );
    NotificationDetails notificationDetails = NotificationDetails(
      android: androidNotificationDetails,
    );
    await notificationPlugin.show(id, title, body, notificationDetails);
  }
}
