
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_text.dart';
import '../screens/detail_screen.dart';

class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.icon = const Icon(Icons.person),
    this.profileImageUrl = '',
    this.atProfile = false,
    required this.date,
    this.imageUrl = '',
    required this.numOfLikes,
  });

  final String name;
  final String post;
  final String description;
  final Icon icon;
  final String profileImageUrl;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final bool atProfile;

  // Enhancement 2: Profile image with default person icon.
  Widget buildProfileImage() {
    if (profileImageUrl.isEmpty) {
      return CircleAvatar(
        radius: ScreenUtil().setSp(20),
        backgroundColor: Colors.grey.shade200,
        child: icon,
      );
    }

    return CircleAvatar(
      radius: ScreenUtil().setSp(20),
      backgroundColor: Colors.grey.shade200,
      child: ClipOval(
        child: profileImageUrl.startsWith('http')
            ? Image.network(
                profileImageUrl,
                width: ScreenUtil().setSp(40),
                height: ScreenUtil().setSp(40),
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.person);
                },
              )
            : Image.asset(
                profileImageUrl,
                width: ScreenUtil().setSp(40),
                height: ScreenUtil().setSp(40),
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.person);
                },
              ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          if (!atProfile) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailScreen(
                  userName: name,
                  postContent: description,
                  date: date,
                  numOfLikes: numOfLikes,
                  imageUrl: imageUrl,
                  profileImageUrl: profileImageUrl,
                ),
              ),
            );
          }
        },
        child: Padding(
          padding: EdgeInsets.all(ScreenUtil().setSp(15)),
          child: Row(
            children: [
              buildProfileImage(),
              SizedBox(
                width: ScreenUtil().setWidth(10),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: name,
                      fontSize: ScreenUtil().setSp(20),
                      color: Colors.black,
                      fontWeight: FontWeight.w800,
                    ),
                    CustomText(
                      text: 'Posted: $post',
                      fontSize: ScreenUtil().setSp(13),
                      color: Colors.black,
                    ),
                    CustomText(
                      text: description,
                      fontSize: ScreenUtil().setSp(12),
                      color: Colors.black,
                      fontStyle: FontStyle.italic,
                    ),
                    SizedBox(
                      height: ScreenUtil().setHeight(5),
                    ),
                    CustomText(
                      text: date,
                      fontSize: ScreenUtil().setSp(12),
                      color: Colors.grey.shade400,
                    ),
                  ],
                ),
              ),
              const Icon(Icons.more_horiz),
            ],
          ),
        ),
      ),
    );
  }
}
