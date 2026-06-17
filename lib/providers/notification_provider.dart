import 'package:flutter/material.dart';
import '../models/notification_model.dart';
import '../services/mock_notification_service.dart';

class NotificationProvider with ChangeNotifier {
  final MockNotificationService _service = MockNotificationService();
  List<NotificationModel> _notifications = [];
  bool _isLoading = false;

  List<NotificationModel> get notifications => _notifications;
  bool get isLoading => _isLoading;

  int get unreadCount => _notifications.where((n) => !n.isRead).length;

  Future<void> fetchNotifications(String userId) async {
    _isLoading = true;
    notifyListeners();

    _notifications = await _service.getUserNotifications(userId);
    
    _isLoading = false;
    notifyListeners();
  }

  Future<void> markAsRead(String notificationId) async {
    await _service.markAsRead(notificationId);
    final index = _notifications.indexWhere((n) => n.id == notificationId);
    if (index != -1) {
      final old = _notifications[index];
      _notifications[index] = NotificationModel(
        id: old.id,
        userId: old.userId,
        title: old.title,
        body: old.body,
        timestamp: old.timestamp,
        isRead: true,
      );
      notifyListeners();
    }
  }
}
