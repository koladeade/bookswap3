import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) return web;
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'YOUR_WEB_API_KEY',
    appId: 'YOUR_WEB_APP_ID',
    messagingSenderId: 'YOUR_WEB_MSG_SENDER_ID',
    projectId: 'bookswap3',
    authDomain: 'bookswap3.firebaseapp.com',
    storageBucket: 'bookswap3.appspot.com',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'YOUR_ANDROID_API_KEY',
    appId: 'YOUR_ANDROID_APP_ID',
    messagingSenderId: 'YOUR_ANDROID_MSG_SENDER_ID',
    projectId: 'bookswap3',
    storageBucket: 'bookswap3.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCIBjLYz7WjM7DRNNlpl0jlhImejgzQLhY',
    appId: '1:758281486021:ios:7e8e8c3e057ec6d60b7aac',
    messagingSenderId: '758281486021',
    projectId: 'bookswap3-3e205',
    storageBucket: 'bookswap3-3e205.firebasestorage.app',
    iosBundleId: 'com.example.bookswap3',
  );

  static const FirebaseOptions macos = ios;
  static const FirebaseOptions windows = web;
}