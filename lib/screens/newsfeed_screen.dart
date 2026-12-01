import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

class _PostData {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String? imagePath;
  final String? avatarPath;

  const _PostData({
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    this.hasImage = false,
    this.imagePath,
    this.avatarPath,
  });
}

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  static const List<_PostData> _posts = [
    _PostData(
      userName: 'Ako si Man',
      postContent: 'Bleh',
      numOfLikes: 100,
      avatarPath: 'assets/images/avatar1.png',
      date: 'October 11',
    ),
    _PostData(
      userName: 'Mace Pogi',
      postContent: 'melamba pogi',
      numOfLikes: 200,
      hasImage: true,
      imagePath: 'assets/images/post1.jpg',
      avatarPath: 'assets/images/avatar2.jpg',
      date: 'December 2',
    ),
    _PostData(
      userName: 'Cyrus Robles',
      postContent: 'Kamusta mga ka-Flutter!',
      numOfLikes: 45,
      hasImage: true,
      imagePath: 'assets/images/post2.jpg',
      avatarPath: 'assets/images/avatar1.png',
      date: 'December 3',
    ),
    _PostData(
      userName: 'Roben Juanatas',
      postContent: 'Kicking off the holiday season with ICpEP-NCR!',
      numOfLikes: 312,
      hasImage: true,
      avatarPath: 'assets/images/avatar2.jpg',
      date: 'December 4',
    ),
    _PostData(
      userName: 'Andrea Santos',
      postContent: 'Working on Lab Activity 2A: List Widgets today.',
      numOfLikes: 78,
      date: 'December 5',
    ),
    _PostData(
      userName: 'Miguel Reyes',
      postContent: 'Class break selfie!',
      numOfLikes: 154,
      hasImage: true,
      imagePath: 'assets/images/post3.jpg',
      avatarPath: 'assets/images/avatar1.png',
      date: 'December 6',
    ),
    _PostData(
      userName: 'Bea Alonzo',
      postContent: 'Testing dynamic placeholders in NewsFeedCard!',
      numOfLikes: 89,
      hasImage: true,
      date: 'December 7',
    ),
    _PostData(
      userName: 'Carlo Mendoza',
      postContent: 'Tambay sa lab after class.',
      numOfLikes: 23,
      hasImage: true,
      imagePath: 'assets/images/post4.jpg',
      avatarPath: 'assets/images/avatar2.jpg',
      date: 'December 8',
    ),
    _PostData(
      userName: 'Daniella Cruz',
      postContent: 'New teal color palette looks clean!',
      numOfLikes: 267,
      hasImage: true,
      imagePath: 'assets/images/post5.jpg',
      date: 'December 9',
    ),
    _PostData(
      userName: 'Ethan Villanueva',
      postContent: 'Ready for the weekend.',
      numOfLikes: 142,
      avatarPath: 'assets/images/avatar1.png',
      date: 'December 10',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        return NewsFeedCard(
          userName: post.userName,
          postContent: post.postContent,
          numOfLikes: post.numOfLikes,
          hasImage: post.hasImage,
          imagePath: post.imagePath,
          avatarPath: post.avatarPath,
          date: post.date,
        );
      },
    );
  }
}
