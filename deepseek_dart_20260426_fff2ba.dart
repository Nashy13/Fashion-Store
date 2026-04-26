class Order {
  final String id;
  final String userId;
  final List<Map<String, dynamic>> items;
  final double totalAmount;
  final String status;
  final DateTime createdAt;
  final Map<String, dynamic> deliveryDetails;

  Order({
    required this.id,
    required this.userId,
    required this.items,
    required this.totalAmount,
    required this.status,
    required this.createdAt,
    required this.deliveryDetails,
  });

  factory Order.fromFirestore(Map<String, dynamic> data, String docId) {
    return Order(
      id: docId,
      userId: data['userId'] ?? '',
      items: List<Map<String, dynamic>>.from(data['items'] ?? []),
      totalAmount: (data['totalAmount'] ?? 0).toDouble(),
      status: data['status'] ?? 'pending',
      createdAt: (data['createdAt'] as dynamic).toDate(),
      deliveryDetails: data['deliveryDetails'] ?? {},
    );
  }
}