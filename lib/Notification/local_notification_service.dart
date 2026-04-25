import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:managementnew2/data/utlity.dart';

class LocalNotificationService {
  static FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();
  // ignore: strict_top_level_inference
  static onTap(NotificationResponse notificationResponse) {}
  static Future init() async {
    InitializationSettings settings = InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      iOS: DarwinInitializationSettings(),
    );
    flutterLocalNotificationsPlugin.initialize(
      settings,
      onDidReceiveNotificationResponse: onTap,
      onDidReceiveBackgroundNotificationResponse: onTap,
    );
  }

  //basic Notification
  // static void showBasicNotification() async {
  //   AndroidNotificationDetails android = AndroidNotificationDetails(
  //     'id 1',
  //     'basic notifcation',
  //     importance: Importance.max,
  //     priority: Priority.high,
  //   );
  //   NotificationDetails details = NotificationDetails(android: android);
  //   await flutterLocalNotificationsPlugin.show(
  //     0, // id حق الاشعار
  //     'ًWarning Notification', // عنوان الاشعار
  //     'Your expenses have become greater than your income S ${total()}', // جسم الاشعار
  //     details,
  //     payload: "Payload Data", // عند الضغط على الاشعار ينقلك الى التطبيق
  //   );
  // }

  static Future showBasicNotification(
    String titleNotification,
    String bodyNotification,
  ) async {
    AndroidNotificationDetails android = AndroidNotificationDetails(
      'id 1',
      'basic notification',
      importance: Importance.max,
      priority: Priority.high,
    );

    NotificationDetails details = NotificationDetails(android: android);

    await flutterLocalNotificationsPlugin.show(
      0,
      titleNotification, // عنوان الاشعار
      '$bodyNotification ${total()}', // جسم الاشعار
      details,
      payload: "Payload Data", // عند الضغط على الاشعار ينقلك الى التطبيق
    );
  }
}
