import 'package:flutter/material.dart';
import '../widgets/notification.dart' as notif;

// One notification's data.
class NotificationItem {
  const NotificationItem({
    required this.name,
    required this.post,
    required this.description,
  });

  final String name;
  final String post;
  final String description;
}

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});
  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final List<NotificationItem> _notifications = const [
    NotificationItem(name: 'Mark Ivan', post: 'Post', description: 'Liked your photo'),
    NotificationItem(name: 'Kenneth Caponga', post: 'Post', description: 'Commented on your post'),
    NotificationItem(name: 'Ana Reyes', post: 'Post', description: 'Shared your post'),
    NotificationItem(name: 'John Cruz', post: 'Post', description: 'Tagged you in a photo'),
    NotificationItem(name: 'Maria Santos', post: 'Post', description: 'Liked your comment'),
    NotificationItem(name: 'Paolo Lim', post: 'Post', description: 'Replied to your comment'),
    NotificationItem(name: 'Jessa Dela Cruz', post: 'Post', description: 'Posted a new photo'),
    NotificationItem(name: 'Carlo Mendoza', post: 'Post', description: 'Mentioned you in a post'),
    NotificationItem(name: 'Bea Villanueva', post: 'Post', description: 'Liked your post'),
    NotificationItem(name: 'Ethan Tan', post: 'Post', description: 'Commented on your photo'),
    NotificationItem(name: 'Sofia Garcia', post: 'Post', description: 'Shared a memory with you'),
    NotificationItem(name: 'Miguel Ramos', post: 'Post', description: 'Liked your post'),
    NotificationItem(name: 'Alyssa Bautista', post: 'Post', description: 'Posted in your group'),
    NotificationItem(name: 'Josh Navarro', post: 'Post', description: 'Reacted to your story'),
    NotificationItem(name: 'Trisha Flores', post: 'Post', description: 'Commented on your post'),
    NotificationItem(name: 'Rafael Aquino', post: 'Post', description: 'Tagged you in a post'),
    NotificationItem(name: 'Camille Ong', post: 'Post', description: 'Liked your photo'),
    NotificationItem(name: 'Daniel Pascual', post: 'Post', description: 'Shared your photo'),
    NotificationItem(name: 'Nicole Ferrer', post: 'Post', description: 'Replied to your comment'),
    NotificationItem(name: 'Gabriel Soriano', post: 'Post', description: 'Posted a new update'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      // ListView scrolls, so 20 rows no longer overflow.
      // separated() puts a Divider between rows.
      child: ListView.separated(
        itemCount: _notifications.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = _notifications[index];
          return notif.Notification(
            name: item.name,
            post: item.post,
            description: item.description,
            profile:'assets/images/profile${index + 1}.png',
          );
        },
      ),
    );
  }
}