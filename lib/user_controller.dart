
import 'package:cloud_firestore/cloud_firestore.dart';

class UserController {
  final CollectionReference<Map<String, dynamic>> users =
      FirebaseFirestore.instance.collection('users');

  Stream<QuerySnapshot<Map<String, dynamic>>> StreamUsers() {
    return users.snapshots();
  }

  Future<void> createUsers(String name, String description) {
    return users.add({
      'name': name,
      'description': description,
    });
  }
}
