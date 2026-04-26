import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product.dart';
import '../models/order.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Products
  Future<List<Product>> getProducts({String? category}) async {
    try {
      Query query = _firestore.collection('products');
      if (category != null && category != 'All') {
        query = query.where('category', isEqualTo: category);
      }
      QuerySnapshot snapshot = await query.get();
      return snapshot.docs
          .map((doc) => Product.fromFirestore(doc.data() as Map<String, dynamic>, doc.id))
          .toList();
    } catch (e) {
      rethrow;
    }
  }

  Future<Product?> getProductById(String id) async {
    try {
      DocumentSnapshot doc = await _firestore.collection('products').doc(id).get();
      if (doc.exists) {
        return Product.fromFirestore(doc.data() as Map<String, dynamic>, doc.id);
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }

  // Orders
  Future<void> createOrder(Order order) async {
    try {
      await _firestore.collection('orders').doc(order.id).set({
        'userId': order.userId,
        'items': order.items,
        'totalAmount': order.totalAmount,
        'status': order.status,
        'createdAt': order.createdAt,
        'deliveryDetails': order.deliveryDetails,
      });
    } catch (e) {
      rethrow;
    }
  }

  Stream<List<Order>> getUserOrders(String userId) {
    return _firestore
        .collection('orders')
        .where('userId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => Order.fromFirestore(doc.data() as Map<String, dynamic>, doc.id))
            .toList());
  }

  // Update User Profile
  Future<void> updateUserProfile(String userId, Map<String, dynamic> data) async {
    await _firestore.collection('users').doc(userId).set(data, SetOptions(merge: true));
  }

  Future<Map<String, dynamic>> getUserProfile(String userId) async {
    DocumentSnapshot doc = await _firestore.collection('users').doc(userId).get();
    if (doc.exists) {
      return doc.data() as Map<String, dynamic>;
    }
    return {};
  }
}