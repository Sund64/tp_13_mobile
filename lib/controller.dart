import 'package:cloud_firestore/cloud_firestore.dart';

class Controller {
  final CollectionReference _usersCollection =
      FirebaseFirestore.instance.collection('users');

  // READ (real-time)
  Stream<QuerySnapshot> StreamUsers() {
    return _usersCollection.snapshots();
  }

  // CREATE
  Future<void> createUsers({
    required String name,
    required String description,
  }) async {
    await _usersCollection.add({
      'name': name,
      'description': description,
      'createdAt': DateTime.now().toIso8601String(),
    });
  }
}