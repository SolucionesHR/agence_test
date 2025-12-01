
class AppUser {
  final String uid;
  final String? displayName;
  final String? email;
  final String? photoURL;
  final String? provider;

  AppUser({
    required this.uid,
    this.displayName,
    this.email,
    this.photoURL,
    this.provider,
  });

  factory AppUser.fromFirebaseUser(dynamic user, String provider) {
    return AppUser(
      uid: user.uid,
      displayName: user.displayName,
      email: user.email,
      photoURL: user.photoURL,
      provider: provider,
    );
  }
}