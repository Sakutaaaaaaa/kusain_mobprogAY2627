
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.date = '',
    this.imageUrl,
    this.icon,
  });

  final String name;
  final String post;
  final String description;
  final String date;
  final String? imageUrl;
  final Icon? icon;

  // Default profile picture when no image is available.
  Widget buildDefaultImage() {
    return CircleAvatar(
      radius: ScreenUtil().setSp(24),
      backgroundColor: FB_LIGHT_PRIMARY,
      child: Icon(
        Icons.person,
        size: ScreenUtil().setSp(28),
        color: FB_DARK_PRIMARY,
      ),
    );
  }

  // Supports network images, asset images, and empty values.
  Widget buildLeading() {
    if (icon != null) {
      return SizedBox(
        width: ScreenUtil().setWidth(48),
        height: ScreenUtil().setHeight(48),
        child: Center(child: icon),
      );
    }

    if (imageUrl == null || imageUrl!.isEmpty) {
      return buildDefaultImage();
    }

    return CircleAvatar(
      radius: ScreenUtil().setSp(24),
      backgroundColor: FB_LIGHT_PRIMARY,
      child: ClipOval(
        child: imageUrl!.startsWith('http')
            ? Image.network(
                imageUrl!,
                width: ScreenUtil().setWidth(48),
                height: ScreenUtil().setHeight(48),
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return buildDefaultImage();
                },
              )
            : Image.asset(
                imageUrl!,
                width: ScreenUtil().setWidth(48),
                height: ScreenUtil().setHeight(48),
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return buildDefaultImage();
                },
              ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: ScreenUtil().setWidth(15),
        vertical: ScreenUtil().setHeight(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          buildLeading(),

          SizedBox(width: ScreenUtil().setWidth(12)),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(16),
                  color: FB_DARK_PRIMARY,
                  fontWeight: FontWeight.w800,
                ),

                SizedBox(height: ScreenUtil().setHeight(2)),

                CustomText(
                  text: 'Posted: $post',
                  fontSize: ScreenUtil().setSp(13),
                  color: Colors.black87,
                ),

                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.grey[700]!,
                  fontStyle: FontStyle.italic,
                ),

                if (date.isNotEmpty) ...[
                  SizedBox(height: ScreenUtil().setHeight(2)),
                  CustomText(
                    text: date,
                    fontSize: ScreenUtil().setSp(11),
                    color: FB_SECONDARY,
                  ),
                ],
              ],
            ),
          ),

          SizedBox(width: ScreenUtil().setWidth(8)),

          const Icon(
            Icons.more_horiz,
            color: FB_DARK_PRIMARY,
          ),
        ],
      ),
    );
  }
}
