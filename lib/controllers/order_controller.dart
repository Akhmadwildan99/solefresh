import 'package:flutter/foundation.dart';
import '../models/order_model.dart';

class OrderController extends ChangeNotifier {
  List<OrderModel> _orders = [];
  bool _isLoading = false;

  bool get isLoading => _isLoading;

  List<OrderModel> get activeOrders => _orders
      .where((o) => o.status == OrderStatus.pending || o.status == OrderStatus.inCleaning)
      .toList();

  List<OrderModel> get completedOrders => _orders
      .where((o) => o.status == OrderStatus.delivered || o.status == OrderStatus.cancelled)
      .toList();

  Future<void> loadOrders() async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 600));

    _orders = [
      OrderModel(
        id: 'o1',
        orderNumber: 'SC-8291',
        shoeName: 'Nike Dunk Low',
        serviceName: 'Deep Clean',
        price: 35.00,
        status: OrderStatus.inCleaning,
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
        imageUrl: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=80&q=80',
      ),
      OrderModel(
        id: 'o2',
        orderNumber: 'SC-7104',
        shoeName: 'Jordan 1 Retro',
        serviceName: 'Full Restoration',
        price: 89.00,
        status: OrderStatus.delivered,
        createdAt: DateTime.now().subtract(const Duration(days: 3)),
        imageUrl: 'https://images.unsplash.com/photo-1600185365926-3a2ce3cdb9eb?w=80&q=80',
        pickupLocation: 'Downtown Hub',
      ),
      OrderModel(
        id: 'o3',
        orderNumber: 'SC-6033',
        shoeName: 'Adidas Ultraboost',
        serviceName: 'Nano Protection',
        price: 20.00,
        status: OrderStatus.pending,
        createdAt: DateTime.now().subtract(const Duration(hours: 3)),
      ),
    ];

    _isLoading = false;
    notifyListeners();
  }
}
