import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../providers/notification_provider.dart';
import '../../providers/auth_provider.dart';

class NotificationsScreen extends StatefulWidget {
  @override
  _NotificationsScreenState createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final user = Provider.of<AuthProvider>(context, listen: false).user;
      if (user != null) {
        Provider.of<NotificationProvider>(context, listen: false).fetchNotifications(user.id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final notifProvider = Provider.of<NotificationProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Notifications'),
      ),
      body: notifProvider.isLoading
          ? Center(child: CircularProgressIndicator())
          : notifProvider.notifications.isEmpty
              ? Center(child: Text('No notifications right now.'))
              : ListView.builder(
                  padding: EdgeInsets.all(16),
                  itemCount: notifProvider.notifications.length,
                  itemBuilder: (context, index) {
                    final notif = notifProvider.notifications[index];
                    final dateStr = DateFormat('MMM dd, hh:mm a').format(notif.timestamp);

                    return Card(
                      color: notif.isRead ? Colors.white : Colors.blue.shade50,
                      elevation: notif.isRead ? 1 : 3,
                      margin: EdgeInsets.only(bottom: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Colors.blue.withOpacity(0.2),
                          child: Icon(notif.isRead ? Icons.notifications_none : Icons.notifications_active, color: Colors.blue),
                        ),
                        title: Text(notif.title, style: TextStyle(fontWeight: notif.isRead ? FontWeight.normal : FontWeight.bold)),
                        subtitle: Text('${notif.body}\n$dateStr'),
                        isThreeLine: true,
                        onTap: () {
                          if (!notif.isRead) {
                            notifProvider.markAsRead(notif.id);
                          }
                        },
                      ),
                    );
                  },
                ),
    );
  }
}

