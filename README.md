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