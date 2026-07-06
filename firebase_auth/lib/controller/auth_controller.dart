import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/utils.dart';

class AuthController {
  FirebaseAuth auth = FirebaseAuth.instance;
  Future<void> register(String Email, String Password) async {
    try {
      auth.createUserWithEmailAndPassword(email: Email, password: Password);
      Get.snackbar("Firebase", "Register Succesfully");
    } catch (e) {
      Get.snackbar("Firebas", "Register Failed ${e.toString()}");
    }
  }
}
