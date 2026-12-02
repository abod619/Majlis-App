import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthRepository {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  bool _initialized = false;

  Future<void> _init() async {
    if (_initialized) return;
    await _googleSignIn.initialize();
    _initialized = true;
  }

  Future<User?> signInWthGoogle() async {
    await _init();

    // نافذة اختيار حساب قوقل
    final GoogleSignInAccount googleUser = await _googleSignIn.authenticate();

    //ناخذ التوكن من حساب قوقل
    final GoogleSignInAuthentication googleAuth = googleUser.authentication;

    // نحولها الى بيانات دخول يفهمها فاير بيس
    final credential = GoogleAuthProvider.credential(
      idToken: googleAuth.idToken,
    );

    // نسجل دخول المستخدم في فاير بيس
    final userCredential = await _auth.signInWithCredential(credential);
    final user = userCredential.user;

    if (user != null && userCredential.additionalUserInfo!.isNewUser) {
      await _saveUser(user);
    }
    return user;
  }

  // تسجيل الدخول ب الايميل

  Future<User?> loginWithEmail(String email, String password) async {
    final result = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return result.user;
  }

  // انشاء  حساب ب الايميل
  Future<User?> registerWithEmail(
    String name,
    String email,
    String password,
  ) async {
    final result = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = result.user;
    if (user != null) {
      //عشان نحفظ الاسم
      await result.user?.updateDisplayName(name);
      await _saveUser(user, name: name);
    }

    return result.user;
  }

  // حفظ بيانات المستخدم في فاير ستور
  Future<void> _saveUser(User user, {String? name}) async {
    await _firestore.collection('users').doc(user.uid).set({
      'uid': user.uid,
      'name': name ?? user.displayName ?? "",
      'email': user.email ?? "",
      'photoUrl': user.photoURL ?? "",
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}
