// ignore_for_file: unnecessary_string_interpolations, avoid_print, use_build_context_synchronously

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:foods_app/controller/logincon.dart';
import 'package:foods_app/view/nav_bar.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:get/get.dart';

class AuthServices {
  static FirebaseAuth auth = FirebaseAuth.instance;
  static Savelogin savelogin = Savelogin();

  // Sign Up (Email/Password)
  static void signUp(
      BuildContext context, String emails, String passwords) async {
    try {
      UserCredential userCredential =
          await auth.createUserWithEmailAndPassword(
        email: emails,
        password: passwords,
      );

      await savelogin.login();

      await Savelogin.saveUserInfo(
        userCredential.user?.displayName ?? 'User',
        emails,
        userCredential.user?.photoURL,
        isGoogle: false, // NOT Google login
      );

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const NavBars()),
        (route) => false,
      );
    } catch (e) {
      print("${e.toString()}");
    }
  }

  // Sign In (Email/Password)
  static void signIn(BuildContext context, String emails, String passwords) async {
    try {
      UserCredential userCredential =
          await auth.signInWithEmailAndPassword(email: emails, password: passwords);

      await savelogin.login();

      await Savelogin.saveUserInfo(
        userCredential.user?.displayName ?? 'User',
        emails,
        userCredential.user?.photoURL,
        isGoogle: false, // NOT Google login
      );

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const NavBars()),
        (route) => false,
      );
    } catch (e) {
      print("${e.toString()}");
    }
  }

  // Google Sign-In
  GoogleSignIn googleSignIn = GoogleSignIn();

  void signInWithGoogle(BuildContext context) async {
    try {
      GoogleSignInAccount? useracc = await googleSignIn.signIn();
      if (useracc == null) {
        Get.snackbar("Cancel", "User cancelled login");
        return;
      }

      GoogleSignInAuthentication userAuth = await useracc.authentication;
      final credential = GoogleAuthProvider.credential(
        idToken: userAuth.idToken,
        accessToken: userAuth.accessToken,
      );

      await auth.signInWithCredential(credential);
      await savelogin.login();

      await Savelogin.saveUserInfo(
        useracc.displayName ?? 'User',
        useracc.email,
        useracc.photoUrl,
        isGoogle: true, // Google login
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => NavBars()),
      );

      Get.snackbar("Google", "Login Success");
    } catch (e) {
      Get.snackbar("Google", "Login Failed: ${e.toString()}");
    }
  }
}
