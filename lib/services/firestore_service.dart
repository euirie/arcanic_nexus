import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/service_item.dart';

class FirestoreService {
  final CollectionReference _servicesRef =
      FirebaseFirestore.instance.collection('services');

  // CREATE
  Future<void> addService({
    required String title,
    required String description,
    required String iconName,
    required String userEmail,
  }) async {
    await _servicesRef.add({
      'title': title.trim(),
      'description': description.trim(),
      'iconName': iconName,
      'createdBy': userEmail,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  // READ (Real-time stream ordered by newest first)
  Stream<List<ServiceItem>> streamServices() {
    return _servicesRef
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ServiceItem.fromFirestore(doc))
            .toList());
  }

  // UPDATE
  Future<void> updateService({
    required String id,
    required String title,
    required String description,
    required String iconName,
  }) async {
    await _servicesRef.doc(id).update({
      'title': title.trim(),
      'description': description.trim(),
      'iconName': iconName,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  // DELETE
  Future<void> deleteService(String id) async {
    await _servicesRef.doc(id).delete();
  }
}