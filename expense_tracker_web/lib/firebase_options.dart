import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      // Web
      return const FirebaseOptions(
        apiKey: "AIzaSyAr4da9L5xQl3Tc_-lpaQ5THZU8rv_RfOg",
        authDomain: "expensetrackerweb-bcf65.firebaseapp.com",
        projectId: "expensetrackerweb-bcf65",
        storageBucket: "expensetrackerweb-bcf65.firebasestorage.app",
        messagingSenderId: "56895036370",
        appId: "1:56895036370:web:f4fc786213afa4dba2060b",
      );
    }
    throw UnsupportedError("DefaultFirebaseOptions are not set for this platform.");
  }
}
