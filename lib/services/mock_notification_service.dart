import '../models/notification_model.dart';

class MockNotificationService {
  final List<NotificationModel> _notifications = [
    NotificationModel(
      id: 'n1',
      userId: '1',
      title: 'Claim Approved',
      body: 'Your claim for General Consultation (\$50.00) has been approved.',
      timestamp: DateTime.now().subtract(Duration(hours: 2)),
    ),
    NotificationModel(
      id: 'n2',
      userId: '1',
      title: 'New Feature',
      body: 'Welcome to SmartHealth Prototype!',
      timestamp: DateTime.now().subtract(Duration(days: 1)),
      isRead: true,
    ),
  ];

  Future<List<NotificationModel>> getUserNotifications(String userId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _notifications.where((n) => n.userId == userId).toList();
  }

  Future<void> markAsRead(String notificationId) async {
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
    }
  }
}
