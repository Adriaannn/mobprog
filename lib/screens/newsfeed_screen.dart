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
      imagePath: 'assets/images/post_image.png',
      avatarPath: 'assets/images/avatar2.jpg',
      date: 'December 2',
    ),
    _PostData(
      userName: 'Mace Pogi',
      postContent: 'Mainggit kayong lahat',
      numOfLikes: 45,
      hasImage: true,
      imagePath: 'assets/images/post2.jpg',
      avatarPath: 'assets/images/avatar2.jpg',
      date: 'December 3',
    ),
    _PostData(
      userName: 'Papa Piolo P',
      postContent: 'Ayaw aq kausapin ng jowa q guys:(',
      numOfLikes: 312,
      hasImage: true,
      imagePath: 'assets/images/image.png',
      date: 'December 4',
    ),
    _PostData(
      userName: 'Arya The Goat',
      postContent: 'A girl has no name',
      numOfLikes: 78,
      date: 'December 5',
    ),
    _PostData(
      userName: 'Ako si Man',
      postContent: 'Class break selfie!',
      numOfLikes: 154,
      hasImage: true,
      imagePath: 'assets/images/post3.jpg',
      avatarPath: 'assets/images/avatar1.png',
      date: 'December 6',
    ),
    _PostData(
      userName: 'Robert Baratheon',
      postContent: 'Bwisit na baboy to',
      numOfLikes: 89,
      date: 'December 7',
    ),
    _PostData(
      userName: 'Papa Piolo P',
      postContent: 'Felt delete, might cute later',
      numOfLikes: 23,
      hasImage: true,
      imagePath: 'assets/images/post4.jpg',
      avatarPath: 'assets/images/avatar2.jpg',
      date: 'December 8',
    ),
    _PostData(
      userName: 'Drei Lang Sakalam',
      postContent: 'Ako to si Jeo Ong',
      numOfLikes: 267,
      hasImage: true,
      imagePath: 'assets/images/post5.jpg',
      date: 'December 9',
    ),
    _PostData(
      userName: 'Robb Stark',
      postContent: 'Excited nako sa wedding ni tropa',
      numOfLikes: 142,
      date: 'December 10',
    ),
    _PostData(
      userName: 'Joffrey The King',
      postContent: 'Sinampal ako ni Tito?!?! Like does he not see that I am the KING?!?!?!?!',
      numOfLikes: 142,
      hasImage: true,
      imagePath: 'assets/images/joffrey.png',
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
