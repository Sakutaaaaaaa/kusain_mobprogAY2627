# Mahathir B. Kusain
# 2024-1006306
# INF241

Laboratory 0: Discussion -  I'm having a hard time when I verify the license of this flutter because I have 1 issue found during the flutter doctor check which I troubleshoot by installing the Android SDK Command-line Tools in Android Studio

Laboratory 1: Discussion - I integrated images into newsfeed_card. dart using Flutter's Image. network() widget and an optional postImageUr1 parameter to display images dynamically. I used the has Image boolean to control whether the post shows an image, and a placeholder is displayed if the image is missing or fails to load.

Laboratory 2: Discussion -  For efficient management of ten items and twenty notifications, I structured their information within lists (_PostItem and _NotificationItem) to display them on demand using ListView.builder and ListView.separated. The app's code involves dynamic posts parameters, a stateful AppBar title, four BottomNavigationBar tabs, unique Kusain Social theme, and a new color scheme in constants.dart file. Some of the problems I encountered include text overflow of notification texts, shifting of the bottom bar once the fourth tab is pressed, and incorrect PageView child index alignment relative to navigation items.

Laboratory 2: Discussion - I integrated reusable widgets such as PostCard and CustomInfo into the NewsFeed, Notifications, and Profile screens to maintain consistent layouts, while addressing image loading issues, widget customization, and screen navigation through proper asset and network image handling, fallback images, and code adjustments.