import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import '../models/app_user.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  AppUser? _currentUser;
  AppUser? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;

  /* ----------  Email / Password (simulado)  ---------- */
  Future<bool> signInWithEmail(String email, String password) async {
    try {
      await Future.delayed(const Duration(seconds: 1));
      _currentUser = AppUser(
        uid: 'simulated_user',
        displayName: email.split('@')[0],
        email: email,
        provider: 'email',
      );
      return true;
    } catch (e) {
      throw Exception('Error en el inicio de sesión: $e');
    }
  }

  Future<bool> trySilentGoogle() async {
    try {
      await _googleSignIn.initialize(
        serverClientId: '466830663230-veorc0ote66hjdie46canapb4npb52ps.apps.googleusercontent.com',
      );
      final account = await _googleSignIn.attemptLightweightAuthentication();
      if (account == null) return false;

      final googleAuth = account.authentication;
      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );
      final result = await _auth.signInWithCredential(credential);
      _currentUser = AppUser.fromFirebaseUser(result.user!, 'google');
      return true;
    } on GoogleSignInException catch (_) {
      return false; // sin cuenta rápida → mostramos botón
    } catch (e) {
      return false;
    }
  }

  Future<bool> signInWithGoogle() async {
    try {
      await _googleSignIn.initialize(
        serverClientId: '466830663230-veorc0ote66hjdie46canapb4npb52ps.apps.googleusercontent.com',
      );

      final GoogleSignInAccount? googleUser = await _googleSignIn.authenticate();
      if (googleUser == null) return false; // cancelado

      final googleAuth = googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      final result = await _auth.signInWithCredential(credential);
      _currentUser = AppUser.fromFirebaseUser(result.user!, 'google');
      return true;
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) return false; // invisible
      throw Exception('Google Sign-In error: ${e.code} – ${e.description}');
    } catch (e) {
      throw Exception('Error en Google Sign-In: $e');
    }
  }

  Future<bool> signInWithFacebook() async {
    try {
      final LoginResult result = await FacebookAuth.instance.login();
      if (result.status == LoginStatus.success) {
        final AccessToken accessToken = result.accessToken!;
        final OAuthCredential credential =
        FacebookAuthProvider.credential(accessToken.tokenString);

        final UserCredential userCredential =
        await _auth.signInWithCredential(credential);
        _currentUser = AppUser.fromFirebaseUser(userCredential.user!, 'facebook');
        return true;
      }
      return false;
    } catch (e) {
      throw Exception('Error en Facebook Sign-In: $e');
    }
  }

  /* ----------  Cerrar sesión  ---------- */
  Future<void> signOut() async {
    try {
      await _auth.signOut();
      await _googleSignIn.disconnect();
      await FacebookAuth.instance.logOut();
      _currentUser = null;
    } catch (e) {
      throw Exception('Error al cerrar sesión: $e');
    }
  }
}