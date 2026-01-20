/// Notification model for the Fit Track app
class AppNotification {
  final String id;
  final String title;
  final String message;
  final NotificationType type;
  final DateTime dateTime;
  final bool isRead;
  final String? actionRoute;

  AppNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.type,
    required this.dateTime,
    this.isRead = false,
    this.actionRoute,
  });

  AppNotification copyWith({
    String? id,
    String? title,
    String? message,
    NotificationType? type,
    DateTime? dateTime,
    bool? isRead,
    String? actionRoute,
  }) {
    return AppNotification(
      id: id ?? this.id,
      title: title ?? this.title,
      message: message ?? this.message,
      type: type ?? this.type,
      dateTime: dateTime ?? this.dateTime,
      isRead: isRead ?? this.isRead,
      actionRoute: actionRoute ?? this.actionRoute,
    );
  }
}

enum NotificationType {
  workout,
  meal,
  goal,
  achievement,
  reminder,
  system,
}

extension NotificationTypeExtension on NotificationType {
  String get displayName {
    switch (this) {
      case NotificationType.workout:
        return 'Workout';
      case NotificationType.meal:
        return 'Meal';
      case NotificationType.goal:
        return 'Goal';
      case NotificationType.achievement:
        return 'Achievement';
      case NotificationType.reminder:
        return 'Reminder';
      case NotificationType.system:
        return 'System';
    }
  }
}
