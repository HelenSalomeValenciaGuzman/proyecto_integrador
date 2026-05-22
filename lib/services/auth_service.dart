import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  final _auth = FirebaseAuth.instance;
  final _google = GoogleSignIn();



 final FirebaseFirestore _db =
      FirebaseFirestore.instance;
  // Stream del estado de sesión
  Stream<User?> get authStateChanges =>
      _auth.authStateChanges();

  // Registrar con email y contraseña
  Future<User?> register(
      String email, String password, String name, String phone, String role) async {
       UserCredential credential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
        User? user = credential.user;

    // GUARDAR EN FIRESTORE
    await _db.collection("users")
        .doc(user!.uid)
        .set({

      "uid": user.uid,
      "name": name,
      "email": email,
      "role": "user",
      "createdAt":
      FieldValue.serverTimestamp(),
    });

    return user;
  }

  // Iniciar sesión con email y contraseña
  Future<User?> login(
      String email, String password) async {
    UserCredential credential =
    await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    return credential.user;
  }

  // Iniciar sesión con Google
  Future<UserCredential?> signInWithGoogle() async {
    final googleUser = await _google.signIn();
    if (googleUser == null) return null;
    final auth = await googleUser.authentication;
    final credential = GoogleAuthProvider.credential(
      accessToken: auth.accessToken,
      idToken: auth.idToken,
    );
    return await _auth.signInWithCredential(credential);
  }

  // Cerrar sesión
  Future<void> signOut() async {
    await _google.signOut();
    await _auth.signOut();
  }
}