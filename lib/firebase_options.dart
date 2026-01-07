import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart' show kIsWeb, defaultTargetPlatform, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      // Web Firebase config
      return FirebaseOptions(
        apiKey: "AIzaSyA3TLp8Io1FVt71kInNAa77gav6D03nyLs",
        authDomain: "grocery-app-77c50.firebaseapp.com",
        projectId: "grocery-app-77c50",
        storageBucket: "grocery-app-77c50.firebasestorage.app",
        messagingSenderId: "358773426590",
        appId: "1:358773426590:web:57c779629f5b5bc5626e8f",
      );
    }

    if (defaultTargetPlatform == TargetPlatform.android) {
      // Android Firebase config
      return FirebaseOptions(
        apiKey: "YOUR_ANDROID_API_KEY",
        appId: "YOUR_ANDROID_APP_ID",
        messagingSenderId: "YOUR_ANDROID_SENDER_ID",
        projectId: "grocery-app-77c50",
        storageBucket: "grocery-app-77c50.firebasestorage.app",
      );
    }

    throw UnsupportedError('This platform is not supported yet');
  }
}
