import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }

    return android;
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyB0Yh75dczcIGwSOO-mZsBuJrso34iYeQY',
    appId: '1:612714771077:web:4505f26c01a005e5172fec',
    messagingSenderId: '612714771077',
    projectId: 'spacenews-core-fa7fb',
    authDomain: 'spacenews-core-fa7fb.firebaseapp.com',
    storageBucket: 'spacenews-core-fa7fb.firebasestorage.app',
    measurementId: 'G-VY6J8PHB5M',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDOwi3KM1BOWFxYaBngfMFSwgmIo0trU7c',
    appId: '1:612714771077:android:20f622d173dddb5f172fec',
    messagingSenderId: '612714771077',
    projectId: 'spacenews-core-fa7fb',
    storageBucket: 'spacenews-core-fa7fb.firebasestorage.app',
  );
}
