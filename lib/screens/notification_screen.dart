import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/notification.dart' as notif;

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  static const List<Map<String, String>> _notifications = [
    {
      'name': 'Ako si Man',
      'post': 'Bleh',
      'description': 'Liked your recent photo.',
    },
    {
      'name': 'Mace Pogi',
      'post': 'melamba pogi',
      'description': 'Commented: Looking sharp!',
    },
    {
      'name': 'Cyrus Robles',
      'post': 'Kamusta',
      'description': 'Shared your post to their story.',
    },
    {
      'name': 'Roben Juanatas',
      'post': 'Holiday kickoff',
      'description': 'Tagged you in a post.',
    },
    {
      'name': 'Andrea Santos',
      'post': 'Flutter Lab 2A',
      'description': 'Reacted love to your status.',
    },
    {
      'name': 'Miguel Reyes',
      'post': 'Morning coffee',
      'description': 'Mentioned you in a comment.',
    },
    {
      'name': 'Bea Alonzo',
      'post': 'Weekend vibes',
      'description': 'Sent you a friend request.',
    },
    {
      'name': 'Carlo Mendoza',
      'post': 'Study group',
      'description': 'Invited you to an event.',
    },
    {
      'name': 'Daniella Cruz',
      'post': 'UI Design tips',
      'description': 'Liked your comment.',
    },
    {
      'name': 'Ethan Villanueva',
      'post': 'Campus walk',
      'description': 'Shared a memory with you.',
    },
    {
      'name': 'Fiona Bautista',
      'post': 'New playlist',
      'description': 'Commented: Drop the link!',
    },
    {
      'name': 'Gabriel Torres',
      'post': 'Coding night',
      'description': 'Reacted haha to your post.',
    },
    {
      'name': 'Hannah Garcia',
      'post': 'Midterm prep',
      'description': 'Sent you a message.',
    },
    {
      'name': 'Ivan Navarro',
      'post': 'Basketball game',
      'description': 'Tagged you in 3 photos.',
    },
    {
      'name': 'Jasmine Flores',
      'post': 'Sunset view',
      'description': 'Liked your profile picture.',
    },
    {
      'name': 'Kevin Ramos',
      'post': 'Project demo',
      'description': 'Commented: Great job team!',
    },
    {
      'name': 'Lara Castillo',
      'post': 'Food trip',
      'description': 'Checked in near your area.',
    },
    {
      'name': 'Marco Aquino',
      'post': 'Tech talk',
      'description': 'Shared your post.',
    },
    {
      'name': 'Nicole Pascual',
      'post': 'Rainy afternoon',
      'description': 'Reacted care to your update.',
    },
    {
      'name': 'Oscar Lim',
      'post': 'Final sprint',
      'description': 'Poked you.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: _notifications.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = _notifications[index];
          return notif.Notification(
            name: item['name']!,
            post: item['post']!,
            description: item['description']!,
          );
        },
      ),
    );
  }
}
