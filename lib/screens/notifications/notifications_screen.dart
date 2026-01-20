import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../models/notification.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final List<AppNotification> _notifications = [
    AppNotification(
        id: '1',
        title: 'Workout Complete!',
        message: 'You finished Morning Yoga. Great job!',
        type: NotificationType.workout,
        dateTime: DateTime.now().subtract(const Duration(hours: 1))),
    AppNotification(
        id: '2',
        title: 'Weekly Goal Achieved',
        message: 'You\'ve reached your step goal for the week!',
        type: NotificationType.achievement,
        dateTime: DateTime.now().subtract(const Duration(hours: 3)),
        isRead: true),
    AppNotification(
        id: '3',
        title: 'Reminder',
        message: 'Don\'t forget your evening workout at 6 PM',
        type: NotificationType.reminder,
        dateTime: DateTime.now().subtract(const Duration(hours: 5))),
    AppNotification(
        id: '4',
        title: 'Meal Logged',
        message: 'Lunch has been added to your diary',
        type: NotificationType.meal,
        dateTime: DateTime.now().subtract(const Duration(days: 1)),
        isRead: true),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: AppColors.textDark),
            onPressed: () => Navigator.pop(context)),
        title: Text('Notifications',
            style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: AppColors.textDark)),
        actions: [
          TextButton(
              onPressed: () => setState(() {
                    for (var n in _notifications) {
                      n = n.copyWith(isRead: true);
                    }
                  }),
              child: Text('Mark all read',
                  style: GoogleFonts.poppins(color: AppColors.primary))),
        ],
      ),
      body: _notifications.isEmpty
          ? Center(
              child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                  Icon(Icons.notifications_off_outlined,
                      size: 64, color: AppColors.textGrey),
                  const SizedBox(height: 16),
                  Text('No notifications',
                      style: GoogleFonts.poppins(
                          fontSize: 16, color: AppColors.textGrey)),
                ]))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _notifications.length,
              itemBuilder: (ctx, i) =>
                  _buildNotificationCard(_notifications[i]),
            ),
    );
  }

  Widget _buildNotificationCard(AppNotification notification) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: notification.isRead
            ? Colors.grey.shade50
            : AppColors.primary.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: notification.isRead
            ? null
            : Border.all(color: AppColors.primary.withOpacity(0.2)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
                color: _getTypeColor(notification.type).withOpacity(0.1),
                borderRadius: BorderRadius.circular(12)),
            child: Icon(_getTypeIcon(notification.type),
                color: _getTypeColor(notification.type)),
          ),
          const SizedBox(width: 12),
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text(notification.title,
                    style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        color: AppColors.textDark)),
                const SizedBox(height: 4),
                Text(notification.message,
                    style: GoogleFonts.poppins(
                        fontSize: 13, color: AppColors.textGrey)),
                const SizedBox(height: 8),
                Text(_formatTime(notification.dateTime),
                    style: GoogleFonts.poppins(
                        fontSize: 11, color: AppColors.textGrey)),
              ])),
          if (!notification.isRead)
            Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                    color: AppColors.primary, shape: BoxShape.circle)),
        ],
      ),
    );
  }

  Color _getTypeColor(NotificationType type) {
    switch (type) {
      case NotificationType.workout:
        return AppColors.primary;
      case NotificationType.achievement:
        return const Color(0xFFFFB300);
      case NotificationType.reminder:
        return const Color(0xFF1E88E5);
      case NotificationType.meal:
        return const Color(0xFF43A047);
      default:
        return AppColors.textGrey;
    }
  }

  IconData _getTypeIcon(NotificationType type) {
    switch (type) {
      case NotificationType.workout:
        return Icons.fitness_center;
      case NotificationType.achievement:
        return Icons.emoji_events;
      case NotificationType.reminder:
        return Icons.alarm;
      case NotificationType.meal:
        return Icons.restaurant;
      default:
        return Icons.notifications;
    }
  }

  String _formatTime(DateTime dt) {
    final diff = DateTime.now().difference(dt);
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    return '${diff.inDays}d ago';
  }
}
