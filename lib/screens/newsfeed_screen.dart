import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        NewsFeedCard(
          userName: 'Cyrus Robles',
          postContent: 'Kamusta',
          numOfLikes: 100,
          avatarPath: 'assets/images/avatar1.png',
          date: 'October 11',
        ),
        NewsFeedCard(
          userName: 'Roben Juanatas',
          postContent: 'melamba pogi',
          numOfLikes: 200,
          hasImage: true,
          imagePath: 'assets/images/post_image.png',
          avatarPath: 'assets/images/avatar2.jpg',
          date: 'December 2',
        ),
      ],
    );
  }
}
