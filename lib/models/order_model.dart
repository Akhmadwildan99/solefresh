enum OrderStatus { pending, inCleaning, delivered, cancelled }

extension OrderStatusExtension on OrderStatus {
  String get label {
    switch (this) {
      case OrderStatus.pending:
        return 'Pending';
      case OrderStatus.inCleaning:
        return 'In Cleaning';
      case OrderStatus.delivered:
        return 'Delivered';
      case OrderStatus.cancelled:
        return 'Cancelled';
    }
  }
}

class OrderModel {
  final String id;
  final String orderNumber;
  final String shoeName;
  final String serviceName;
  final double price;
  final OrderStatus status;
  final DateTime createdAt;
  final String? imageUrl;
  final String? pickupLocation;

  const OrderModel({
    required this.id,
    required this.orderNumber,
    required this.shoeName,
    required this.serviceName,
    required this.price,
    required this.status,
    required this.createdAt,
    this.imageUrl,
    this.pickupLocation,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'] as String,
      orderNumber: json['order_number'] as String,
      shoeName: json['shoe_name'] as String,
      serviceName: json['service_name'] as String,
      price: (json['price'] as num).toDouble(),
      status: OrderStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => OrderStatus.pending,
      ),
      createdAt: DateTime.parse(json['created_at'] as String),
      imageUrl: json['image_url'] as String?,
      pickupLocation: json['pickup_location'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'order_number': orderNumber,
        'shoe_name': shoeName,
        'service_name': serviceName,
        'price': price,
        'status': status.name,
        'created_at': createdAt.toIso8601String(),
        'image_url': imageUrl,
        'pickup_location': pickupLocation,
      };
}
