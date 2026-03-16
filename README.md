# 📁 Lite File Manager

A simple file manager for Android: navigate through folders, view file sizes, and delete files.

## Technologies

* **Flutter & Dart**
* **State Management:** `ChangeNotifier` + `ListenableBuilder` (for granular UI updates)
* **permission_handler:** For robust Android storage permission management
* **open_filex:** To seamlessly open various file types in native applications
* **lottie:** For custom, engaging loading animations

## Features

* **Clean Architecture:** Strict separation between Data (Service), Business Logic (Controller), and Presentation (UI) layers.
* **Asynchronous Processing:** Uses asynchronous data streams (`list()`) instead of synchronous blocking calls to ensure zero UI freezes, even in folders with thousands of files.
* **Smooth Navigation:** Custom `PageRouteBuilder` transitions (slide + fade) for recursive folder navigation, making the app feel incredibly fast and tactile.
* **Interactive Breadcrumbs:** Dynamic top-bar navigation to easily track and jump back through the directory tree.

## The Process

I started by laying down a foundation - separating the file system API calls into a dedicated Service and managing the state with a Controller. 

Once the core logic was stable, I focused on the UX. I replaced blocking synchronous disk reads with asynchronous streams so the UI never drops a frame. To make the app feel alive, I integrated custom Lottie animations for loading states and meticulously tweaked the page transition curves for folder navigation.

## Running the Project (Android)

*Note: Since this app requires real file system access, it is highly recommended to run it on a physical Android device or a fully configured emulator.*

Since this repository contains only the core source code, please follow these steps to integrate and run it on an Android device or emulator:

1. Create a new Flutter project.
2. Navigate into your new project directory.
3. Replace the default lib folder with the lib folder from this repository.
4. Copy the assets folder from this repository into the root of your new project.
5. Open your pubspec.yaml file and add the required dependencies and assets:
```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  open_filex: ^4.5.0
  google_fonts: ^6.3.2
  lottie: ^3.1.2
  permission_handler: ^12.0.1
  path_provider: ^2.1.5

flutter:
  uses-material-design: true
  assets:
    - assets/animations/
```

6. Install the dependencies.
7. Add the following line to your `android/app/src/main/AndroidManifest.xml` (inside the `<manifest>` tag, but outside <application>):
```
<uses-permission android:name="android.permission.MANAGE_EXTERNAL_STORAGE" />
```

8. Connect an Android device or start an Android emulator, then run.

## Preview

![App Demo](https://github.com/ingvar-m/file-manager-lite/blob/main/file_manager_lite.gif)
