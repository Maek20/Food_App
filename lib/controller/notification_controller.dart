import 'dart:convert';
import 'package:foods_app/models/notification.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NotificationController {
  static const String _notificationsKey = 'notifications';

  // Save notification
  static Future<void> addNotification(NotificationModel notification) async {
    final prefs = await SharedPreferences.getInstance();
    
    // Get existing notifications
    List<NotificationModel> notifications = await getNotifications();
    
    // Add new notification at the beginning
    notifications.insert(0, notification);
    
    // Convert to JSON
    List<String> notificationsJson = notifications
        .map((notif) => jsonEncode(notif.toJson()))
        .toList();
    
    // Save to SharedPreferences
    await prefs.setStringList(_notificationsKey, notificationsJson);
  }

  // Get all notifications
  static Future<List<NotificationModel>> getNotifications() async {
    final prefs = await SharedPreferences.getInstance();
    
    List<String>? notificationsJson = prefs.getStringList(_notificationsKey);
    
    if (notificationsJson == null || notificationsJson.isEmpty) {
      return [];
    }
    
    return notificationsJson
        .map((json) => NotificationModel.fromJson(jsonDecode(json)))
        .toList();
  }

  // Mark notification as read
  static Future<void> markAsRead(String id) async {
    final prefs = await SharedPreferences.getInstance();
    
    List<NotificationModel> notifications = await getNotifications();
    
    // Update the notification
    notifications = notifications.map((notif) {
      if (notif.id == id) {
        return notif.copyWith(isRead: true);
      }
      return notif;
    }).toList();
    
    // Save updated list
    List<String> notificationsJson = notifications
        .map((notif) => jsonEncode(notif.toJson()))
        .toList();
    
    await prefs.setStringList(_notificationsKey, notificationsJson);
  }

  // Delete notification
  static Future<void> deleteNotification(String id) async {
    final prefs = await SharedPreferences.getInstance();
    
    List<NotificationModel> notifications = await getNotifications();
    
    // Remove the notification
    notifications.removeWhere((notif) => notif.id == id);
    
    // Save updated list
    List<String> notificationsJson = notifications
        .map((notif) => jsonEncode(notif.toJson()))
        .toList();
    
    await prefs.setStringList(_notificationsKey, notificationsJson);
  }

  // Clear all notifications
  static Future<void> clearAllNotifications() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_notificationsKey);
  }

  // Get unread count
  static Future<int> getUnreadCount() async {
    List<NotificationModel> notifications = await getNotifications();
    return notifications.where((notif) => !notif.isRead).length;
  }
}