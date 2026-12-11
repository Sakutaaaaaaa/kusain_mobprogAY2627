
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/post_card.dart';
import '../widgets/custom_text.dart';
import '../constants.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final String profileName = 'Matt Kusain';
  final String profileImage =
      'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg';

  final int followers = 1000;
  final int following = 150;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 200,
                    decoration: const BoxDecoration(
                      color: Colors.grey,
                      image: DecorationImage(
                        image: NetworkImage(
                          'https://picsum.photos/id/1018/800/400',
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -50,
                    left: 20,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CircleAvatar(
                          radius: 50,
                          backgroundImage: NetworkImage(profileImage),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey[300],
                            child: const Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              SizedBox(height: 55.h),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: profileName,
                      fontWeight: FontWeight.bold,
                      fontSize: 20.sp,
                      color: Colors.black,
                    ),

                    SizedBox(height: 5.h),

                    Row(
                      children: [
                        CustomText(
                          text: followers.toString(),
                          fontSize: 15.sp,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: 10.w),
                        CustomText(
                          text: 'followers',
                          fontSize: 15.sp,
                          color: Colors.grey,
                        ),
                        SizedBox(width: 5.w),
                        Icon(
                          Icons.circle,
                          size: 5.sp,
                          color: Colors.grey,
                        ),
                        SizedBox(width: 5.w),
                        CustomText(
                          text: following.toString(),
                          fontSize: 15.sp,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: 10.w),
                        CustomText(
                          text: 'following',
                          fontSize: 15.sp,
                          color: Colors.grey,
                        ),
                      ],
                    ),

                    SizedBox(height: 10.h),

                    Row(
                      children: [
                        CustomButton(
                          buttonName: 'Follow',
                          onPressed: () {},
                        ),
                        SizedBox(width: 10.w),
                        CustomButton(
                          buttonName: 'Message',
                          onPressed: () {},
                          buttonType: 'outlined',
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: 10.h),

              TabBar(
                indicatorColor: FB_DARK_PRIMARY,
                tabs: [
                  Tab(
                    child: CustomText(
                      text: 'Posts',
                      fontSize: 15.sp,
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'About',
                      fontSize: 15.sp,
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'Photos',
                      fontSize: 15.sp,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),

              SizedBox(
                height: 2000.h,
                child: TabBarView(
                  children: [
                    _posts(),
                    _about(),
                    _photos(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Enhancement 3: Reuse PostCard for profile posts.
  Widget _posts() {
    return Column(
      children: [
        PostCard(
          userName: profileName,
          postContent: 'Kamusta!',
          numOfLikes: 100,
          date: 'October 11',
          profileImageUrl: profileImage,
        ),

        PostCard(
          userName: profileName,
          postContent: 'Exploring Flutter network images and custom widgets!',
          numOfLikes: 100,
          date: 'October 11',
          hasImage: true,
          postImageUrl: 'https://picsum.photos/id/237/600/400',
          profileImageUrl: profileImage,
        ),

        PostCard(
          userName: profileName,
          postContent: 'Testing local asset image in PostCard.',
          numOfLikes: 100,
          date: 'October 11',
          hasImage: true,
          postImageUrl: 'assets/images/owl.jpg',
          profileImageUrl: profileImage,
        ),
      ],
    );
  }

  
// Enhancement 4: About tab.
Widget _about() {
  return Column(
    children: [
      CustomInformation(
        name: 'Works',
        post: 'Krusty Crab',
        description: 'Description',
        date: '',
        numOfLikes: 0,
        imageUrl: 'https://picsum.photos/id/1062/200/200',
      ),

      CustomInformation(
        name: 'Graduated',
        post: 'National University',
        description: 'BSIT MWA',
        date: '',
        numOfLikes: 0,
        imageUrl: 'assets/images/NUCCITLogo_Black.png',
      ),

      CustomInformation(
        name: 'In a relationship',
        post: 'Manila',
        description: 'Since 2001',
        date: '',
        numOfLikes: 0,
        icon: Icon(
          Icons.favorite,
          size: 35.sp,
        ),
      ),
    ],
  );
}


  // Enhancement 5: Photos tab using GridView.
  Widget _photos() {
    return GridView.count(
      primary: false,
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: [
        Image.network(
          'https://picsum.photos/id/237/400/400',
          fit: BoxFit.cover,
        ),
        Image.network(
          'https://picsum.photos/id/1025/400/400',
          fit: BoxFit.cover,
        ),
        Image.network(
          'https://picsum.photos/id/1074/400/400',
          fit: BoxFit.cover,
        ),
        Image.network(
          'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
          fit: BoxFit.cover,
        ),
      ],
    );
  }
}
