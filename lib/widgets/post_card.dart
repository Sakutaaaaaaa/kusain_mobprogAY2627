
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'custom_text.dart';
import '../screens/detail_screen.dart';

class PostCard extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String? profileImageUrl;
  final String? postImageUrl;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    this.numOfLikes = 0,
    this.hasImage = false,
    required this.date,
    this.profileImageUrl,
    this.postImageUrl,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  late int likes;
  bool isLiked = false;
  bool showCommentField = false;
  bool showComments = false;

  final TextEditingController commentController =
      TextEditingController();

  final List<String> comments = [];

  @override
  void initState() {
    super.initState();
    likes = widget.numOfLikes;
  }

  @override
  void dispose() {
    commentController.dispose();
    super.dispose();
  }

  // Enhancement 1: Navigate to DetailScreen.
  void openPostDetails() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(
          userName: widget.userName,
          postContent: widget.postContent,
          date: widget.date,
          numOfLikes: likes,
          imageUrl: widget.hasImage
              ? widget.postImageUrl ?? ''
              : '',
          profileImageUrl: widget.profileImageUrl ?? '',
        ),
      ),
    );
  }

  // Like button functionality
  void toggleLike() {
    setState(() {
      isLiked = !isLiked;
      likes += isLiked ? 1 : -1;
    });
  }

  // Add comment functionality
  void addComment() {
    final comment = commentController.text.trim();

    if (comment.isEmpty) return;

    setState(() {
      comments.add(comment);
      commentController.clear();
      showComments = true;
      showCommentField = false;
    });

    FocusScope.of(context).unfocus();
  }

  // Share button functionality
  void sharePost() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Post shared successfully!'),
      ),
    );
  }

  // Default profile image
  Widget buildDefaultProfileImage() {
    return CircleAvatar(
      radius: 20.r,
      backgroundColor: FB_LIGHT_PRIMARY,
      child: Icon(
        Icons.person,
        color: FB_DARK_PRIMARY,
        size: 25.sp,
      ),
    );
  }

  // Network or asset profile image
  Widget buildProfileImage() {
    if (widget.profileImageUrl == null ||
        widget.profileImageUrl!.isEmpty) {
      return buildDefaultProfileImage();
    }

    return CircleAvatar(
      radius: 20.r,
      backgroundColor: FB_LIGHT_PRIMARY,
      child: ClipOval(
        child: widget.profileImageUrl!.startsWith('http')
            ? Image.network(
                widget.profileImageUrl!,
                width: 40.w,
                height: 40.h,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Icon(
                    Icons.person,
                    color: FB_DARK_PRIMARY,
                    size: 25.sp,
                  );
                },
              )
            : Image.asset(
                widget.profileImageUrl!,
                width: 40.w,
                height: 40.h,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Icon(
                    Icons.person,
                    color: FB_DARK_PRIMARY,
                    size: 25.sp,
                  );
                },
              ),
      ),
    );
  }

  // Default post image placeholder
  Widget buildImagePlaceholder() {
    return Container(
      width: double.infinity,
      height: 180.h,
      decoration: BoxDecoration(
        color: FB_TEXT_COLOR_WHITE,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: FB_LIGHT_PRIMARY),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.image_outlined,
            size: 45.sp,
            color: FB_SECONDARY,
          ),
          SizedBox(height: 5.h),
          const Text(
            'Post image placeholder',
            style: TextStyle(color: FB_DARK_PRIMARY),
          ),
        ],
      ),
    );
  }

  // Network or asset post image
  Widget buildPostImage() {
    if (widget.postImageUrl == null ||
        widget.postImageUrl!.isEmpty) {
      return buildImagePlaceholder();
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: widget.postImageUrl!.startsWith('http')
          ? Image.network(
              widget.postImageUrl!,
              width: double.infinity,
              height: 200.h,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return buildImagePlaceholder();
              },
            )
          : Image.asset(
              widget.postImageUrl!,
              width: double.infinity,
              height: 200.h,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return buildImagePlaceholder();
              },
            ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      surfaceTintColor: Colors.white,
      margin: EdgeInsets.all(10.r),
      child: InkWell(
        onTap: openPostDetails,
        borderRadius: BorderRadius.circular(8.r),
        child: Padding(
          padding: EdgeInsets.all(10.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile header
              Row(
                children: [
                  buildProfileImage(),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: widget.userName,
                          fontSize: 15.sp,
                          color: FB_DARK_PRIMARY,
                          fontWeight: FontWeight.bold,
                        ),
                        Row(
                          children: [
                            CustomText(
                              text: widget.date,
                              fontSize: 12.sp,
                              color: Colors.grey,
                            ),
                            SizedBox(width: 3.w),
                            Icon(
                              Icons.public,
                              color: Colors.grey,
                              size: 15.sp,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.more_horiz,
                    color: FB_DARK_PRIMARY,
                  ),
                ],
              ),

              SizedBox(height: 10.h),

              // Post content
              CustomText(
                text: widget.postContent,
                fontSize: 13.sp,
                color: Colors.black87,
              ),

              SizedBox(height: 10.h),

              // Optional post image
              if (widget.hasImage) buildPostImage(),

              SizedBox(height: 8.h),

              // Like count and comment count
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.thumb_up,
                        color: FB_PRIMARY,
                        size: 15.sp,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        '$likes',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: Colors.grey[700],
                        ),
                      ),
                    ],
                  ),
                  Text(
                    '${comments.length} Comments',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: Colors.grey[700],
                    ),
                  ),
                ],
              ),

              const Divider(),

              // Like, Comment and Share buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  TextButton.icon(
                    onPressed: toggleLike,
                    icon: Icon(
                      isLiked
                          ? Icons.thumb_up
                          : Icons.thumb_up_outlined,
                      color: isLiked ? FB_PRIMARY : FB_DARK_PRIMARY,
                    ),
                    label: CustomText(
                      text: 'Like',
                      fontSize: 12.sp,
                      color: isLiked ? FB_PRIMARY : FB_DARK_PRIMARY,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {
                      setState(() {
                        showCommentField = !showCommentField;
                      });
                    },
                    icon: const Icon(
                      Icons.comment_outlined,
                      color: FB_DARK_PRIMARY,
                    ),
                    label: CustomText(
                      text: 'Comment',
                      fontSize: 12.sp,
                      color: FB_DARK_PRIMARY,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: sharePost,
                    icon: const Icon(
                      Icons.share_outlined,
                      color: FB_DARK_PRIMARY,
                    ),
                    label: CustomText(
                      text: 'Share',
                      fontSize: 12.sp,
                      color: FB_DARK_PRIMARY,
                    ),
                  ),
                ],
              ),

              const Divider(),

              // Comment input
              if (showCommentField)
                Row(
                  children: [
                    buildProfileImage(),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.w,
                        ),
                        decoration: BoxDecoration(
                          color: FB_TEXT_COLOR_WHITE,
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: commentController,
                                decoration: const InputDecoration(
                                  hintText: 'Write a comment...',
                                  border: InputBorder.none,
                                  isDense: true,
                                ),
                                style: const TextStyle(
                                  fontSize: 12,
                                ),
                                onSubmitted: (_) => addComment(),
                              ),
                            ),
                            IconButton(
                              onPressed: addComment,
                              icon: const Icon(
                                Icons.send,
                                color: FB_PRIMARY,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

              SizedBox(height: 10.h),

              // View comments
              GestureDetector(
                onTap: () {
                  setState(() {
                    showComments = !showComments;
                  });
                },
                child: CustomText(
                  text: showComments
                      ? 'Hide comments'
                      : 'View comments',
                  fontSize: 12.sp,
                  fontWeight: FontWeight.bold,
                  color: FB_DARK_PRIMARY,
                ),
              ),

              // Display submitted comments
              if (showComments)
                ...comments.map(
                  (comment) => Padding(
                    padding: EdgeInsets.only(top: 8.h),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          radius: 12.r,
                          backgroundColor: FB_LIGHT_PRIMARY,
                          child: Icon(
                            Icons.person,
                            size: 15.sp,
                            color: FB_DARK_PRIMARY,
                          ),
                        ),
                        SizedBox(width: 8.w),
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.all(10.r),
                            decoration: BoxDecoration(
                              color: FB_TEXT_COLOR_WHITE,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              comment,
                              style: TextStyle(
                                fontSize: 12.sp,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
