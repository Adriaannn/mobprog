A new Flutter project.

1.Did you encounter any errors when running Flutter Doctor?
I checked the Flutter Doctor results for missing tools, Android license issues, and device connection problems. I made sure to address any errors or warnings before proceeding with the project.

2.How did you resolve installation, dependency, SDK, or device-related issues?
I checked that the Flutter SDK was properly installed and configured in the system PATH.

3.What did you learn about configuring a Flutter development environment?
I learned that setting up Flutter requires more than just installing the SDK. Proper configuration of system paths, development tools, platform requirements, and testing devices is also necessary. Flutter Doctor makes it easier to identify and fix setup problems.

4.What practices will you follow to make future Flutter development easier?**\
I will ensure that my development tools and dependencies are always updated and compatible. I will also check my Flutter configuration regularly, use Git to manage project changes, and test applications on different devices to avoid potential issues.

5.What practices will you follow to make future Flutter development easier?
I plan to organize my project files properly, maintain consistent SDK configurations, and keep track of important setup procedures. I will also document any errors I encounter and their solutions so that troubleshooting will be easier in future projects.

## Lab Activity 1: Discussion
To integrate `Image` into `newsfeed_card.dart` dynamically, `NewsFeedCard` accepts `hasImage` (a `bool`) and an optional `imagePath` (`String?`). Inside `_buildPostImage()`, when `hasImage` is `false`, the widget returns a minimal `SizedBox(height: ScreenUtil().setHeight(1))` so text-only posts do not reserve image space. When `hasImage` is `true`, it checks `imagePath`: if provided, it renders either `Image.network` (for URLs) or `Image.asset` (for local assets) wrapped in `ClipRRect` with `BoxFit.cover` and an `errorBuilder` fallback to `Placeholder()`; if `imagePath` is omitted, it falls back to `Placeholder()`. This keeps the card layout clean and adaptable whether a post includes an image or not.

## Lab Activity 2: Discussion
To manage the 10 posts in `NewsFeedScreen` and 20 notifications in `NotificationScreen` efficiently, both screens separate data from UI by storing items in structured lists (`List<_PostData>` and `List<Map<String, String>>`) and rendering them lazily with `ListView.builder` and `ListView.separated`. This avoids duplicating widget code and ensures smooth scrolling performance.

For the enhancements:
- **Dynamic Posts:** Each `_PostData` entry supplies distinct `numOfLikes`, `date`, `hasImage`, and optional `imagePath`/`avatarPath` values to `NewsFeedCard`, supporting text-only posts, asset images, and `Placeholder` fallbacks.
- **Dynamic AppBar & Navigation:** `HomeScreen` maps `_selectedIndex` to a `_titles` list (`ImbangBook`, `Notifications`, `Friends`, `Profile`) so the `AppBar` title and styling update automatically when switching tabs via `PageView` or `BottomNavigationBar`.
- **Custom Branding & Palette:** Updated the app name to `ImbangBook` in `main.dart` and `home_screen.dart`, and replaced the color constants in `constants.dart` with a cohesive teal palette.

**Challenges & Solutions:**
1. **Class Name Collision:** The custom `Notification` widget in `widgets/notification.dart` conflicts with Flutter's built-in `Notification` class. Importing it with an alias (`import '../widgets/notification.dart' as notif;`) resolved the ambiguity.
2. **BottomNavigationBar Shifting Behavior:** Adding 4 `BottomNavigationBarItem` entries caused Flutter to switch to shifting mode, hiding unselected colors. Setting `type: BottomNavigationBarType.fixed` kept all tab icons and colors consistent, and matching the `PageView` children count to the 4 tabs prevented out-of-range page errors.