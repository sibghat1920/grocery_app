import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // ADD OR UPDATE USER LOGIN INFO
  Future<void> saveUserLogin(String uid, String email) async {
    await _db.collection('users').doc(uid).set({
      'email': email,
      'loginTime': DateTime.now(),
    });
  }

  // GET USERS STREAM
  Stream<QuerySnapshot> getUsers() {
    return _db.collection('users').snapshots();
  }
}
