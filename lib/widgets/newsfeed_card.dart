import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

class NewsFeedCard extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String? imagePath;
  final String? avatarPath;

  const NewsFeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    this.numOfLikes = 0,
    this.hasImage = false,
    this.imagePath,
    this.avatarPath,
    required this.date,
  });

  @override
  State<NewsFeedCard> createState() => _NewsFeedCardState();
}

class _NewsFeedCardState extends State<NewsFeedCard> {
  bool _isLiked = false;
  late int _likesCount;

  @override
  void initState() {
    super.initState();
    _likesCount = widget.numOfLikes;
  }

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
      _likesCount += _isLiked ? 1 : -1;
    });
  }

  Widget _buildPostImage() {
    if (!widget.hasImage) {
      return SizedBox(height: ScreenUtil().setHeight(1));
    }

    final path = widget.imagePath;
    if (path != null && path.isNotEmpty) {
      final isNetwork = path.startsWith('http');
      return ClipRRect(
        borderRadius: BorderRadius.circular(ScreenUtil().setSp(8)),
        child: isNetwork
            ? Image.network(
                path,
                width: double.infinity,
                height: ScreenUtil().setHeight(200),
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => const Placeholder(),
              )
            : Image.asset(
                path,
                width: double.infinity,
                height: ScreenUtil().setHeight(200),
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => const Placeholder(),
              ),
      );
    }

    return const Placeholder();
  }

  Widget _buildAvatar({double radius = 18}) {
    final avatar = widget.avatarPath;
    return CircleAvatar(
      radius: ScreenUtil().setSp(radius),
      backgroundColor: FB_LIGHT_PRIMARY,
      backgroundImage: avatar != null && avatar.isNotEmpty
          ? (avatar.startsWith('http')
                ? NetworkImage(avatar)
                : AssetImage(avatar) as ImageProvider)
          : null,
      child: avatar == null || avatar.isEmpty
          ? Icon(
              Icons.person,
              color: Colors.white,
              size: ScreenUtil().setSp(radius + 2),
            )
          : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(ScreenUtil().setSp(10)),
      child: Padding(
        padding: EdgeInsets.all(ScreenUtil().setSp(10)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                _buildAvatar(radius: 18),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: widget.userName,
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CustomText(
                          text: widget.date,
                          fontSize: ScreenUtil().setSp(12),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(3)),
                        Icon(
                          Icons.public,
                          color: Colors.grey,
                          size: ScreenUtil().setSp(15),
                        ),
                      ],
                    ),
                  ],
                ),
                const Spacer(),
                const Icon(Icons.more_horiz),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(5)),
            // Post Content
            CustomText(
              text: widget.postContent,
              fontSize: ScreenUtil().setSp(12),
              color: Colors.black,
            ),
            SizedBox(height: ScreenUtil().setHeight(5)),
            _buildPostImage(),
            SizedBox(height: ScreenUtil().setHeight(5)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _PostActionButton(
                  icon: _isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                  label: _likesCount.toString(),
                  color: _isLiked ? FB_PRIMARY : FB_DARK_PRIMARY,
                  onTap: _toggleLike,
                ),
                _PostActionButton(
                  icon: Icons.comment_outlined,
                  label: 'Comment',
                  color: FB_DARK_PRIMARY,
                  onTap: () {},
                ),
                _PostActionButton(
                  icon: Icons.redo,
                  label: 'Share',
                  color: FB_DARK_PRIMARY,
                  onTap: () {},
                ),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(8)),
            Row(
              children: [
                _buildAvatar(radius: 14),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.fromLTRB(
                      ScreenUtil().setSp(10),
                      0,
                      0,
                      0,
                    ),
                    alignment: Alignment.centerLeft,
                    height: ScreenUtil().setHeight(25),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.all(
                        Radius.circular(ScreenUtil().setSp(10)),
                      ),
                    ),
                    child: CustomText(
                      text: 'Write a comment...',
                      fontSize: ScreenUtil().setSp(11),
                      color: Colors.grey,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(10)),
            CustomText(
              text: 'View comments',
              fontSize: ScreenUtil().setSp(12),
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ],
        ),
      ),
    );
  }
}

class _PostActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _PostActionButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(ScreenUtil().setSp(6)),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: ScreenUtil().setWidth(8),
          vertical: ScreenUtil().setHeight(6),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: ScreenUtil().setSp(18)),
            SizedBox(width: ScreenUtil().setWidth(5)),
            CustomText(
              text: label,
              fontSize: ScreenUtil().setSp(12),
              color: color,
            ),
          ],
        ),
      ),
    );
  }
}
