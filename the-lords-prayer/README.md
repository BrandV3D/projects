# The Lords Prayer

A small offline Android and iPhone app displaying the complete Lord's Prayer and other King James Bible prayers. The main menu links to the prayer, prayer library, and app information. Its navy-and-gold interface follows the launcher artwork. The app is named "The Lord's Prayer" on both platforms.

## Build the APK

Open this folder in Android Studio, allow Gradle sync to finish, then choose **Build > Build Bundle(s) / APK(s) > Build APK(s)**. The debug APK is written to `app/build/outputs/apk/debug/app-debug.apk`.

The project uses Android Gradle Plugin 8.7.3, JDK 17, and Android SDK 35.

## Screenshots

Screenshots of the main prayer screen, prayer menu, and each prayer detail screen are saved in `screenshots/`.

## Browser preview

Open `preview.html` in a modern browser to try the main menu, prayer collection, and detail navigation without building or installing the Android app.

## iPhone app

Open `ios/TheLordsPrayer.xcodeproj` in Xcode and run the **TheLordsPrayer** scheme on an iPhone simulator or device. The native SwiftUI app includes the Lord’s Prayer, an offline library of eight prayers, and an About screen. It supports iOS 17 and later.