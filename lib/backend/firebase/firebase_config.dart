import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyAGHFHhraq_utSwn_gFLcHK2rJeKhQDN6w",
            authDomain: "g1-sc703-proyecto-jn-7d203.firebaseapp.com",
            projectId: "g1-sc703-proyecto-jn-7d203",
            storageBucket: "g1-sc703-proyecto-jn-7d203.firebasestorage.app",
            messagingSenderId: "515295664801",
            appId: "1:515295664801:web:d0b814109b5c2347866ee0",
            measurementId: "G-VZX7W1M2RF"));
  } else {
    await Firebase.initializeApp();
  }
}
