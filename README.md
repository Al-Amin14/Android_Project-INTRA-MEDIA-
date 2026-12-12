# INTRA MEDIA

**INTRA MEDIA** is a **Flutter + Firebase** social media app for a university community. Students and alumni can share posts, chat, buy and sell products, read the news, find study notes and connect with alumni, all in one app.

## Features

- **Authentication:** sign up and log in with Firebase Auth, with separate sign-up flows for **Students** and **Alumni**
- **Home feed:** posts from users with images, captions, a double-tap like animation and comments
- **Create posts:** take a photo or choose one from the gallery and post it with a caption (stored in Firebase Storage and Firestore)
- **Follow system:** follow and unfollow users
- **Profiles:** user profile with posts, followers and following
- **Search users** by name
- **Real-time chat:** one-to-one messaging with Cloud Firestore
- **Buy & Sell marketplace:** list a product with an image, price, description, location and seller contact, then browse and view product details
- **News feed:** headlines and categories from NewsAPI (BBC News, Al Jazeera and more)
- **Notes & resources:** quick links to shared study materials on Google Drive
- **Alumni directory:** browse alumni cards
- **Share** posts to other apps
- Curved bottom navigation bar and a splash screen

## Tech Stack

| Category | Packages / Services |
|----------|---------------------|
| Framework | Flutter (Dart) |
| Backend | Firebase Auth, Cloud Firestore, Firebase Storage |
| State management | Provider |
| Networking | http, cached_network_image |
| UI | curved_navigation_bar, font_awesome_flutter, flutter_spinkit, fluttertoast, image_preview |
| Utilities | image_picker, url_launcher, share_plus, uuid, intl, path_provider |
| APIs | [NewsAPI](https://newsapi.org/) |

## Project Structure

```
lib/
├── auth_methods/          # Sign up, login, storing posts and user data in Firebase
├── chating/               # Chat models, services and pages
├── login_screen/          # Login, sign-up, student/alumni selection
├── news_feed_part/        # NewsAPI fetching, models and news screens
├── Sells_Post_shahadat/   # Buy & sell marketplace
├── splash_screen/         # Splash screen and services
├── prividers/             # Provider (user state)
├── Utils/                 # Colors, helpers, user models
├── widgets/               # Home, feed, posts, comments, profile, alumni, notes
├── Widget_ForGloblaUse/   # Reusable text fields, buttons and borders
├── firebase_options.dart
└── main.dart
```

## App Navigation

The bottom navigation bar includes:

1. 🏠 Home (posts feed)
2. 🏷️ Buy & Sell
3. 📰 News
4. ➕ Create Post
5. 📝 Notes & Resources
6. 👥 Alumni
7. 👤 Profile

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (Dart >= 3.4)
- Android Studio or VS Code with the Flutter plugin
- A Firebase project
- A [NewsAPI](https://newsapi.org/) key

### Installation

```bash
git clone https://github.com/Al-Amin14/Android_Project-INTRA-MEDIA-.git
cd Android_Project-INTRA-MEDIA-
flutter pub get
```

### Firebase setup

1. Create a project in the [Firebase Console](https://console.firebase.google.com/).
2. Enable **Email/Password Authentication**, **Cloud Firestore** and **Storage**.
3. Configure the app with the FlutterFire CLI:
   ```bash
   dart pub global activate flutterfire_cli
   flutterfire configure
   ```
   This regenerates `lib/firebase_options.dart` and `android/app/google-services.json`.

### Run with your NewsAPI key

The key is passed at build time, so it's never stored in the code:

```bash
flutter run --dart-define=NEWS_API_KEY=your_newsapi_key
```

Use the same flag with `flutter build apk` for a release build.
